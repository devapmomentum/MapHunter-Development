-- ============================================================================
-- MODO "COMPETENCIA LOCAL / PRIVADA"
-- Migración D: auto-inscripción sin aprobación + inicio exclusivo del creador.
-- ----------------------------------------------------------------------------
-- Filosofía del modo (self-service, a gran escala):
--   * Cualquier usuario autenticado crea una competencia privada y la inicia
--     él mismo, AUNQUE ESTÉ SOLO, sea online o presencial.
--   * Unirse NO requiere aprobación de un administrador: al ingresar por
--     PIN/QR, el jugador queda inscrito como participante ACTIVO al instante.
--   * El ÚNICO que puede iniciar la competencia es su creador
--     (events.created_by_admin_id = auth.uid()). No hay mínimo de jugadores.
--
-- Notas de diseño:
--   * Se reutiliza la maquinaria existente: HomeScreen(eventId) muestra la sala
--     de espera mientras el evento está 'pending' y entra al juego cuando pasa
--     a 'active'. start_event() es la única vía de activación.
--   * El trigger `check_online_event_room_full` SOLO afecta a eventos
--     is_automated + online, por lo que las privadas (no automatizadas) nunca
--     se auto-activan: el creador conserva el control total del inicio.
-- ============================================================================

-- 1. join_private_event ------------------------------------------------------
-- Inscribe al usuario autenticado como participante ACTIVO de una competencia
-- privada, sin pasar por el flujo de solicitud/aprobación (game_requests).
-- SECURITY DEFINER para poder insertar en game_players de forma controlada.
CREATE OR REPLACE FUNCTION public.join_private_event(p_event_id uuid)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_uid          uuid := auth.uid();
  v_event        RECORD;
  v_player_count int := 0;
  v_already      boolean := false;
BEGIN
  IF v_uid IS NULL THEN
    RETURN jsonb_build_object('success', false, 'error', 'AUTH_REQUIRED');
  END IF;

  SELECT id, status, is_private, max_participants
  INTO v_event
  FROM public.events
  WHERE id = p_event_id;

  IF NOT FOUND THEN
    RETURN jsonb_build_object('success', false, 'error', 'EVENT_NOT_FOUND');
  END IF;

  -- Esta vía es EXCLUSIVA de competencias privadas.
  IF NOT COALESCE(v_event.is_private, false) THEN
    RETURN jsonb_build_object('success', false, 'error', 'NOT_PRIVATE');
  END IF;

  IF v_event.status = 'completed' THEN
    RETURN jsonb_build_object('success', false, 'error', 'EVENT_COMPLETED');
  END IF;

  -- ¿Ya es participante? (idempotente: re-entrar no falla)
  SELECT EXISTS (
    SELECT 1 FROM public.game_players
    WHERE event_id = p_event_id AND user_id = v_uid
  ) INTO v_already;

  IF NOT v_already THEN
    -- Capacidad: respetar el máximo definido por el creador (no es un mínimo).
    SELECT COUNT(*) INTO v_player_count
    FROM public.game_players
    WHERE event_id = p_event_id
      AND status NOT IN ('spectator', 'banned');

    IF v_event.max_participants IS NOT NULL
       AND v_player_count >= v_event.max_participants THEN
      RETURN jsonb_build_object('success', false, 'error', 'EVENT_FULL');
    END IF;

    INSERT INTO public.game_players (
      event_id, user_id, status, coins, lives,
      completed_clues_count, is_protected, last_active
    ) VALUES (
      p_event_id, v_uid, 'active', 0, 3,
      0, false, NOW()
    )
    ON CONFLICT (event_id, user_id) DO NOTHING;
  END IF;

  RETURN jsonb_build_object(
    'success',  true,
    'event_id', p_event_id,
    'status',   v_event.status,
    'already',  v_already
  );
END;
$$;

GRANT EXECUTE ON FUNCTION public.join_private_event(uuid) TO authenticated;

-- 2. start_event (reemplazo) -------------------------------------------------
-- Se preserva íntegramente el comportamiento público (bulk-enroll de
-- solicitudes aprobadas + activación). Se AÑADE:
--   (a) Guard de propiedad para privadas: solo el creador puede iniciarlas.
--   (b) Auto-inscripción del creador en privadas (para que pueda jugar solo).
CREATE OR REPLACE FUNCTION public.start_event(p_event_id UUID)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_event           RECORD;
  v_enrolled_count  INT := 0;
  v_req             RECORD;
BEGIN
  -- Auth guard
  IF auth.uid() IS NULL THEN
    RETURN jsonb_build_object('success', false, 'error', 'AUTH_REQUIRED');
  END IF;

  -- Fetch event
  SELECT id, status, type, max_participants, configured_winners,
         is_private, created_by_admin_id
  INTO v_event
  FROM public.events
  WHERE id = p_event_id;

  IF NOT FOUND THEN
    RETURN jsonb_build_object('success', false, 'error', 'EVENT_NOT_FOUND');
  END IF;

  -- ── Privadas: solo el creador puede iniciar ───────────────────────────────
  IF COALESCE(v_event.is_private, false)
     AND v_event.created_by_admin_id IS DISTINCT FROM auth.uid()::text THEN
    RETURN jsonb_build_object('success', false, 'error', 'NOT_OWNER');
  END IF;

  -- Idempotent: already active
  IF v_event.status = 'active' THEN
    RETURN jsonb_build_object('success', true, 'already_active', true);
  END IF;

  -- Only pending events can be activated
  IF v_event.status != 'pending' THEN
    RETURN jsonb_build_object(
      'success', false,
      'error', 'NOT_ELIGIBLE',
      'current_status', v_event.status
    );
  END IF;

  -- ── Privadas: asegurar que el creador esté inscrito (puede iniciar solo) ───
  IF COALESCE(v_event.is_private, false) THEN
    INSERT INTO public.game_players (
      event_id, user_id, status, coins, lives,
      completed_clues_count, is_protected, last_active
    ) VALUES (
      p_event_id, auth.uid(), 'active', 0, 3,
      0, false, NOW()
    )
    ON CONFLICT (event_id, user_id) DO NOTHING;
  END IF;

  -- ────────────────────────────────────────────────────────────────────────────
  -- Bulk-enroll: promote every approved game_request to a game_players row.
  -- Uses INSERT ... ON CONFLICT DO NOTHING so it is safe to run multiple times.
  -- ────────────────────────────────────────────────────────────────────────────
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
      event_id, user_id, status, coins, lives,
      completed_clues_count, is_protected, last_active
    ) VALUES (
      p_event_id, v_req.user_id, 'active', 0, 3,
      0, false, NOW()
    )
    ON CONFLICT (event_id, user_id) DO NOTHING;

    v_enrolled_count := v_enrolled_count + 1;
  END LOOP;

  -- ────────────────────────────────────────────────────────────────────────────
  -- Activate the event
  -- ────────────────────────────────────────────────────────────────────────────
  UPDATE public.events
  SET status = 'active'
  WHERE id = p_event_id
    AND status = 'pending'; -- race-condition guard

  RETURN jsonb_build_object(
    'success',        true,
    'event_id',       p_event_id,
    'bulk_enrolled',  v_enrolled_count
  );
END;
$$;

GRANT EXECUTE ON FUNCTION public.start_event(uuid) TO authenticated;
GRANT EXECUTE ON FUNCTION public.start_event(uuid) TO service_role;
