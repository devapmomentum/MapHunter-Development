-- ============================================================================
-- FIX: Validación de "cantidad de ganadores" (configured_winners)
-- ----------------------------------------------------------------------------
-- Reglas de negocio:
--   * configured_winners ∈ [1, 3] SIEMPRE.
--   * En competencias PRIVADAS el creador define el nº de ganadores, pero
--     NUNCA puede haber más (ni igual) ganadores que participantes: siempre
--     debe quedar al menos un perdedor.
--
-- Modelo de cierre (igual para público y privado): register_race_finisher
-- cierra el evento cuando v_position >= v_required_winners. Para privadas
-- clampeamos v_required_winners a (participantes_vivos - 1) para garantizar el
-- perdedor incluso si alguien se une/sale tras iniciar (en privadas se puede
-- unir gente con el evento ya activo). Por eso el clamp va en runtime con el
-- conteo EN VIVO y no en start_event (donde el conteo aún puede crecer).
--
-- Para los eventos PÚBLICOS no se altera el comportamiento: el online sigue
-- terminando según la cantidad de jugadores (configured_winners se fija
-- dinámicamente en auto_start_online_event) y el clamp privado no aplica.
-- ============================================================================

-- 1. Data-fix: normalizar valores fuera de rango antes de la restricción ------
UPDATE public.events
SET configured_winners = LEAST(GREATEST(COALESCE(configured_winners, 1), 1), 3)
WHERE configured_winners IS NULL
   OR configured_winners < 1
   OR configured_winners > 3;

-- 2. CHECK constraint: configured_winners siempre en [1, 3] -------------------
ALTER TABLE public.events
  DROP CONSTRAINT IF EXISTS events_configured_winners_range;

ALTER TABLE public.events
  ADD CONSTRAINT events_configured_winners_range
  CHECK (configured_winners IS NULL OR (configured_winners BETWEEN 1 AND 3));

-- 3. start_event: normaliza configured_winners a [1,3] (sanidad) -------------
--    Idéntica a la versión vigente (omite `coins`, DEFAULT 400), añadiendo
--    sólo la normalización del rango de ganadores. NO clampea por
--    participantes aquí (pueden seguir uniéndose en privadas activas).
CREATE OR REPLACE FUNCTION public.start_event(p_event_id uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
  v_event           RECORD;
  v_enrolled_count  INT := 0;
  v_req             RECORD;
BEGIN
  IF auth.uid() IS NULL THEN
    RETURN jsonb_build_object('success', false, 'error', 'AUTH_REQUIRED');
  END IF;

  SELECT id, status, type, max_participants, configured_winners,
         is_private, created_by_admin_id
  INTO v_event
  FROM public.events
  WHERE id = p_event_id;

  IF NOT FOUND THEN
    RETURN jsonb_build_object('success', false, 'error', 'EVENT_NOT_FOUND');
  END IF;

  IF COALESCE(v_event.is_private, false)
     AND v_event.created_by_admin_id IS DISTINCT FROM auth.uid()::text THEN
    RETURN jsonb_build_object('success', false, 'error', 'NOT_OWNER');
  END IF;

  IF v_event.status = 'active' THEN
    RETURN jsonb_build_object('success', true, 'already_active', true);
  END IF;

  IF v_event.status != 'pending' THEN
    RETURN jsonb_build_object(
      'success', false,
      'error', 'NOT_ELIGIBLE',
      'current_status', v_event.status
    );
  END IF;

  -- Sanidad: normalizar configured_winners a [1,3] por si llegó fuera de rango.
  IF COALESCE(v_event.configured_winners, 1) < 1
     OR COALESCE(v_event.configured_winners, 1) > 3 THEN
    UPDATE public.events
    SET configured_winners = LEAST(GREATEST(COALESCE(configured_winners, 1), 1), 3)
    WHERE id = p_event_id;
  END IF;

  -- Privadas: auto-inscribir al creador. Se OMITE `coins` (DEFAULT 400).
  IF COALESCE(v_event.is_private, false) THEN
    INSERT INTO public.game_players (
      event_id, user_id, status, lives,
      completed_clues_count, is_protected, last_active
    ) VALUES (
      p_event_id, auth.uid(), 'active', 3,
      0, false, NOW()
    )
    ON CONFLICT (event_id, user_id) DO NOTHING;
  END IF;

  -- Bulk-enroll. Se OMITE `coins` (DEFAULT 400).
  FOR v_req IN
    SELECT gr.user_id
    FROM   public.game_requests gr
    WHERE  gr.event_id = p_event_id
      AND  gr.status   = 'approved'
      AND  NOT EXISTS (
             SELECT 1
             FROM   public.game_players gp
             WHERE  gp.event_id = p_event_id
               AND  gp.user_id  = gr.user_id
           )
  LOOP
    INSERT INTO public.game_players (
      event_id, user_id, status, lives,
      completed_clues_count, is_protected, last_active
    ) VALUES (
      p_event_id, v_req.user_id, 'active', 3,
      0, false, NOW()
    )
    ON CONFLICT (event_id, user_id) DO NOTHING;

    v_enrolled_count := v_enrolled_count + 1;
  END LOOP;

  UPDATE public.events
  SET status = 'active'
  WHERE id = p_event_id
    AND status = 'pending';

  RETURN jsonb_build_object(
    'success',        true,
    'event_id',       p_event_id,
    'bulk_enrolled',  v_enrolled_count
  );
END;
$function$;

GRANT EXECUTE ON FUNCTION public.start_event(uuid) TO authenticated;
GRANT EXECUTE ON FUNCTION public.start_event(uuid) TO service_role;

-- 4. register_race_finisher: clamp de ganadores para privadas ----------------
--    Idéntica a la versión vigente, añadiendo que para eventos privados el
--    nº de ganadores efectivo nunca supere (participantes_vivos - 1), de modo
--    que SIEMPRE quede al menos un perdedor. Para públicos no cambia nada.
CREATE OR REPLACE FUNCTION public.register_race_finisher(p_event_id uuid, p_user_id uuid)
 RETURNS json
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  v_event_status text;
  v_configured_winners int;
  v_is_private boolean;
  v_required_winners int;
  v_total_participants int;
  v_winners_count int;
  v_user_status text;
  v_position int;
  v_prize_amount int;
  v_current_placement int;
  v_distribution_result json;
BEGIN
  -- Security validation — prevent user spoofing
  IF auth.role() != 'service_role' THEN
    IF auth.uid() IS NULL THEN
      RETURN json_build_object('success', false, 'message', 'No autorizado');
    END IF;
    IF auth.uid() != p_user_id AND NOT public.is_admin(auth.uid()) THEN
      RETURN json_build_object('success', false, 'message', 'No autorizado: solo puedes registrar tu propia finalizacion');
    END IF;
  END IF;

  -- A. Lock Event
  SELECT status, configured_winners, is_private
  INTO v_event_status, v_configured_winners, v_is_private
  FROM events
  WHERE id = p_event_id
  FOR UPDATE;

  IF NOT FOUND THEN
    RETURN json_build_object('success', false, 'message', 'Evento no encontrado');
  END IF;

  -- Normalize configured winners to at least 1
  v_required_winners := GREATEST(COALESCE(v_configured_winners, 1), 1);

  -- PRIVADAS: garantizar al menos un perdedor. El nº de ganadores efectivo
  -- nunca puede igualar/superar a los participantes vivos. Usamos el conteo
  -- EN VIVO porque en privadas se puede unir/salir gente tras iniciar.
  IF COALESCE(v_is_private, false) THEN
    SELECT COUNT(*) INTO v_total_participants
    FROM game_players
    WHERE event_id = p_event_id AND status IN ('active', 'completed');

    v_required_winners := GREATEST(LEAST(v_required_winners, v_total_participants - 1), 1);
  END IF;

  -- B. Validate User Status
  SELECT status, final_placement INTO v_user_status, v_current_placement
  FROM game_players
  WHERE event_id = p_event_id AND user_id = p_user_id;

  -- If user is already completed AND event is also completed, return cached result
  IF v_user_status = 'completed' AND v_event_status = 'completed' THEN
     SELECT amount INTO v_prize_amount
     FROM prize_distributions
     WHERE event_id = p_event_id AND user_id = p_user_id;

     RETURN json_build_object(
        'success', true,
        'message', 'Ya has completado esta carrera',
        'position', v_current_placement,
        'prize', COALESCE(v_prize_amount, 0),
        'race_completed', true
     );
  END IF;

  -- Stuck state recovery — user marked completed but event still active
  IF v_user_status = 'completed' AND v_event_status != 'completed' THEN
     SELECT COUNT(*) INTO v_winners_count
     FROM game_players WHERE event_id = p_event_id AND status = 'completed';

     SELECT COUNT(*) INTO v_total_participants
     FROM game_players WHERE event_id = p_event_id AND status IN ('active', 'completed');

     -- Re-aplicar clamp privado con el conteo vigente
     IF COALESCE(v_is_private, false) THEN
       v_required_winners := GREATEST(LEAST(v_required_winners, v_total_participants - 1), 1);
     END IF;

     IF v_winners_count >= v_required_winners OR v_winners_count >= v_total_participants THEN
       SELECT public.distribute_event_prizes(p_event_id) INTO v_distribution_result;

       SELECT amount INTO v_prize_amount
       FROM prize_distributions
       WHERE event_id = p_event_id AND user_id = p_user_id;

       RETURN json_build_object(
          'success', true,
          'position', COALESCE(v_current_placement, v_winners_count),
          'prize', COALESCE(v_prize_amount, 0),
          'race_completed', COALESCE((v_distribution_result->>'success')::boolean, false)
       );
     END IF;

     RETURN json_build_object(
        'success', true,
        'position', COALESCE(v_current_placement, v_winners_count),
        'prize', 0,
        'race_completed', false
     );
  END IF;

  -- If event already completed and user is NOT completed, mark them late
  IF v_event_status = 'completed' THEN
     SELECT COUNT(*) INTO v_winners_count
     FROM game_players WHERE event_id = p_event_id AND status = 'completed';
     v_position := v_winners_count + 1;

     UPDATE game_players
     SET status = 'completed',
         finish_time = NOW(),
         final_placement = v_position,
         completed_clues_count = (SELECT COUNT(*) FROM clues WHERE event_id = p_event_id)
     WHERE event_id = p_event_id AND user_id = p_user_id;

     RETURN json_build_object('success', true, 'position', v_position, 'prize', 0, 'race_completed', true);
  END IF;

  IF v_user_status != 'active' THEN
     RETURN json_build_object('success', false, 'message', 'Usuario no activo en el evento');
  END IF;

  -- C. Count current winners
  SELECT COUNT(*) INTO v_winners_count
  FROM game_players
  WHERE event_id = p_event_id AND status = 'completed';

  -- If podium already full, trigger distribution as recovery
  IF v_winners_count >= v_required_winners THEN
     SELECT public.distribute_event_prizes(p_event_id) INTO v_distribution_result;
     RETURN json_build_object('success', false, 'message', 'Podio completo', 'race_completed', true);
  END IF;

  -- D. Calculate Position
  v_position := v_winners_count + 1;

  -- E. Register Completion with Position
  UPDATE game_players
  SET
    status = 'completed',
    finish_time = NOW(),
    completed_clues_count = (SELECT COUNT(*) FROM clues WHERE event_id = p_event_id),
    final_placement = v_position
  WHERE event_id = p_event_id AND user_id = p_user_id;

  -- F. Check if event should close (Podium Full OR Last Participant)
  SELECT COUNT(*) INTO v_total_participants
  FROM game_players
  WHERE event_id = p_event_id
  AND status IN ('active', 'completed');

  -- Re-aplicar clamp privado con el conteo vigente (puede haber cambiado)
  IF COALESCE(v_is_private, false) THEN
    v_required_winners := GREATEST(LEAST(v_required_winners, v_total_participants - 1), 1);
  END IF;

  IF (v_position >= v_required_winners) OR (v_position >= v_total_participants) THEN
      SELECT public.distribute_event_prizes(p_event_id) INTO v_distribution_result;

      IF COALESCE((v_distribution_result->>'success')::boolean, false) = false THEN
        RETURN json_build_object(
          'success', false,
          'message', COALESCE(v_distribution_result->>'message', 'Error finalizando el evento'),
          'position', v_position,
          'race_completed', false,
          'distribution_result', v_distribution_result
        );
      END IF;

      SELECT amount INTO v_prize_amount
      FROM prize_distributions
      WHERE event_id = p_event_id AND user_id = p_user_id;

      RETURN json_build_object(
        'success', true,
        'position', v_position,
        'prize', COALESCE(v_prize_amount, 0),
        'race_completed', true
      );
  END IF;

  RETURN json_build_object(
    'success', true,
    'position', v_position,
    'prize', 0,
    'race_completed', false
  );

EXCEPTION WHEN OTHERS THEN
  RETURN json_build_object('success', false, 'message', SQLERRM);
END;
$function$;
