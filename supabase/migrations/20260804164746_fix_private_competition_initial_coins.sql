-- 1. join_private_event ------------------------------------------------------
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

  IF NOT COALESCE(v_event.is_private, false) THEN
    RETURN jsonb_build_object('success', false, 'error', 'NOT_PRIVATE');
  END IF;

  IF v_event.status = 'completed' THEN
    RETURN jsonb_build_object('success', false, 'error', 'EVENT_COMPLETED');
  END IF;

  SELECT EXISTS (
    SELECT 1 FROM public.game_players
    WHERE event_id = p_event_id AND user_id = v_uid
  ) INTO v_already;

  IF NOT v_already THEN
    SELECT COUNT(*) INTO v_player_count
    FROM public.game_players
    WHERE event_id = p_event_id
      AND status NOT IN ('spectator', 'banned');

    IF v_event.max_participants IS NOT NULL
       AND v_player_count >= v_event.max_participants THEN
      RETURN jsonb_build_object('success', false, 'error', 'EVENT_FULL');
    END IF;

    INSERT INTO public.game_players (
      event_id, user_id, status, lives,
      completed_clues_count, is_protected, last_active
    ) VALUES (
      p_event_id, v_uid, 'active', 3,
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
$$;

GRANT EXECUTE ON FUNCTION public.start_event(uuid) TO authenticated;
GRANT EXECUTE ON FUNCTION public.start_event(uuid) TO service_role;

-- 3. Data-fix idempotente ----------------------------------------------------
UPDATE public.game_players gp
SET coins = 400
FROM public.events e
WHERE gp.event_id = e.id
  AND e.is_private = true
  AND e.status <> 'completed'
  AND gp.status = 'active'
  AND COALESCE(gp.coins, 0) = 0
  AND NOT EXISTS (
        SELECT 1 FROM public.transactions t
        WHERE t.game_player_id = gp.id
      );
