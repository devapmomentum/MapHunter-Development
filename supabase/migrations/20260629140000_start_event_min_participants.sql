-- ============================================================================
-- FIX: No iniciar una competencia PRIVADA si los participantes <= ganadores
-- ----------------------------------------------------------------------------
-- Regla de negocio (modo privado / local):
--   Siempre debe quedar al menos un PERDEDOR. Por tanto, el creador no puede
--   INICIAR la competencia si la cantidad de participantes inscritos es igual
--   o menor a la cantidad de ganadores configurada (configured_winners).
--   En ese caso start_event aborta SIN activar el evento y devuelve el error
--   'NOT_ENOUGH_PARTICIPANTS' con el detalle (participants / winners) para que
--   el cliente avise al creador.
--
-- Es la contraparte en el INICIO de la validación que ya existe en la creación
-- (configured_winners < max_participants) y del clamp en runtime de
-- register_race_finisher: aquí validamos contra los inscritos REALES, no contra
-- el máximo configurado, porque al iniciar puede haber menos gente de la que
-- permite el cupo.
--
-- Para eventos PÚBLICOS no cambia nada: el guard solo aplica a is_private = true.
-- El resto de la función es idéntica a la versión vigente (20260628140000).
-- ============================================================================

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
  v_required_winners INT;
  v_participant_count INT := 0;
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

  v_required_winners := LEAST(GREATEST(COALESCE(v_event.configured_winners, 1), 1), 3);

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

    -- GUARD: debe haber al menos un perdedor. Contamos los inscritos REALES
    -- (incluido el creador recién asegurado) excluyendo espectadores/baneados.
    -- Si participantes <= ganadores, NO se inicia y se avisa al creador.
    SELECT COUNT(*) INTO v_participant_count
    FROM public.game_players
    WHERE event_id = p_event_id
      AND status NOT IN ('spectator', 'banned');

    IF v_participant_count <= v_required_winners THEN
      RETURN jsonb_build_object(
        'success', false,
        'error', 'NOT_ENOUGH_PARTICIPANTS',
        'participants', v_participant_count,
        'winners', v_required_winners
      );
    END IF;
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
