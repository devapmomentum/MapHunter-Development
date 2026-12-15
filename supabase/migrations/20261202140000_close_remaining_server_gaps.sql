CREATE OR REPLACE FUNCTION public.resolve_acting_user_id(p_user_id uuid)
RETURNS uuid
LANGUAGE sql
STABLE
SET search_path = public
AS $function$
  SELECT CASE WHEN auth.role() = 'service_role' THEN p_user_id ELSE auth.uid() END
$function$;

CREATE OR REPLACE FUNCTION public.set_transaction_auth_uid(p_user_id uuid)
RETURNS void
LANGUAGE sql
SET search_path = public
AS $function$
  SELECT set_config('request.jwt.claim.sub', COALESCE(p_user_id::text, ''), true)
$function$;

CREATE OR REPLACE FUNCTION public.caller_can_act_for_user(p_user_id uuid)
RETURNS boolean
LANGUAGE sql
STABLE
SET search_path = public
AS $function$
  SELECT COALESCE(auth.role() = 'service_role', false)
    OR (auth.uid() IS NOT NULL
        AND (auth.uid() = p_user_id OR COALESCE(public.is_admin(auth.uid()), false)))
$function$;

REVOKE ALL ON FUNCTION public.resolve_acting_user_id(uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.set_transaction_auth_uid(uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.caller_can_act_for_user(uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.resolve_acting_user_id(uuid) TO service_role;
GRANT EXECUTE ON FUNCTION public.set_transaction_auth_uid(uuid) TO service_role;
GRANT EXECUTE ON FUNCTION public.caller_can_act_for_user(uuid) TO service_role;

DROP FUNCTION IF EXISTS public.start_minigame(bigint, integer);
DROP FUNCTION IF EXISTS public.start_minigame(bigint, integer, text);
DROP FUNCTION IF EXISTS public.start_minigame(bigint, integer, text, text, text);

CREATE OR REPLACE FUNCTION public.start_minigame(
  p_clue_id bigint,
  p_min_duration_seconds integer,
  p_ip_hash text DEFAULT NULL,
  p_challenge_hash text DEFAULT NULL,
  p_challenge_nonce text DEFAULT NULL,
  p_user_id uuid DEFAULT NULL
) RETURNS uuid
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $function$
DECLARE
  v_user_id uuid;
  v_session_id uuid;
  v_ttl_seconds integer;
  v_profile_status text;
BEGIN
  v_user_id := public.resolve_acting_user_id(p_user_id);
  IF v_user_id IS NULL THEN
    RAISE EXCEPTION 'Unauthorized';
  END IF;

  IF p_min_duration_seconds IS NULL OR p_min_duration_seconds < 0 THEN
    RAISE EXCEPTION 'Invalid min_duration_seconds';
  END IF;

  SELECT COALESCE(NULLIF((value #>> '{}'), ''), '600')::int
  INTO v_ttl_seconds
  FROM public.app_config
  WHERE key = 'minigame_session_ttl_seconds';

  v_ttl_seconds := GREATEST(COALESCE(v_ttl_seconds, 600), 60);

  SELECT status INTO v_profile_status FROM public.profiles WHERE id = v_user_id;
  IF v_profile_status = 'banned' THEN
    RAISE EXCEPTION 'Blocked: user_id';
  END IF;

  INSERT INTO public.minigame_sessions (
    user_id, clue_id, min_duration_seconds, ip_hash, expires_at,
    challenge_hash, challenge_nonce
  )
  VALUES (
    v_user_id,
    p_clue_id,
    p_min_duration_seconds,
    p_ip_hash,
    now() + (v_ttl_seconds || ' seconds')::interval,
    p_challenge_hash,
    p_challenge_nonce
  )
  RETURNING id INTO v_session_id;

  RETURN v_session_id;
END;
$function$;

DROP FUNCTION IF EXISTS public.set_minigame_challenge(uuid, text, text);

CREATE OR REPLACE FUNCTION public.set_minigame_challenge(
  p_session_id uuid,
  p_challenge_hash text,
  p_challenge_nonce text DEFAULT NULL,
  p_user_id uuid DEFAULT NULL
) RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $function$
DECLARE
  v_user_id uuid;
  v_session RECORD;
BEGIN
  v_user_id := public.resolve_acting_user_id(p_user_id);
  IF v_user_id IS NULL THEN
    RETURN jsonb_build_object('success', false, 'error', 'Unauthorized');
  END IF;

  SELECT * INTO v_session
  FROM public.minigame_sessions
  WHERE id = p_session_id
  FOR UPDATE;

  IF NOT FOUND THEN
    RETURN jsonb_build_object('success', false, 'error', 'Session not found');
  END IF;

  IF v_session.user_id <> v_user_id THEN
    RETURN jsonb_build_object('success', false, 'error', 'Forbidden');
  END IF;

  UPDATE public.minigame_sessions
  SET
    challenge_hash = p_challenge_hash,
    challenge_nonce = coalesce(p_challenge_nonce, challenge_nonce)
  WHERE id = p_session_id;

  RETURN jsonb_build_object('success', true);
END;
$function$;

DROP FUNCTION IF EXISTS public.verify_and_complete_minigame(uuid, text, jsonb);
DROP FUNCTION IF EXISTS public.verify_and_complete_minigame(uuid, text, jsonb, text, boolean);

CREATE OR REPLACE FUNCTION public.verify_and_complete_minigame(
  p_session_id uuid,
  p_answer text DEFAULT '',
  p_result jsonb DEFAULT '{}'::jsonb,
  p_ip_hash text DEFAULT NULL,
  p_challenge_valid boolean DEFAULT false,
  p_user_id uuid DEFAULT NULL
) RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $function$
DECLARE
  v_user_id uuid;
  v_session RECORD;
  v_elapsed_seconds integer;
  v_min_seconds integer;
  v_response jsonb;
  v_past_flags integer;
  v_is_admin boolean;
  v_should_ban boolean;
  v_opaque_error constant text := '0xERR-992A-4B';
BEGIN
  v_user_id := public.resolve_acting_user_id(p_user_id);
  IF v_user_id IS NULL THEN
    RETURN jsonb_build_object('success', false, 'reference_code', '0xERR-AUTH');
  END IF;

  SELECT * INTO v_session FROM public.minigame_sessions
  WHERE id = p_session_id AND user_id = v_user_id
  FOR UPDATE;

  IF NOT FOUND OR v_session.is_completed THEN
    RETURN jsonb_build_object('success', false, 'reference_code', v_opaque_error);
  END IF;

  IF v_session.challenge_hash IS NOT NULL AND p_challenge_valid IS NOT TRUE THEN
    RETURN jsonb_build_object('success', false, 'reference_code', '0xERR-CHALLENGE');
  END IF;

  SELECT COUNT(*) INTO v_past_flags
  FROM public.minigame_sessions
  WHERE user_id = v_user_id AND is_flagged = true AND id != p_session_id;

  v_is_admin := COALESCE(public.is_admin(v_user_id), false);
  v_should_ban := (NOT v_is_admin) AND (v_past_flags > 0);

  IF v_session.expires_at < now() THEN
    UPDATE public.minigame_sessions SET is_flagged = true WHERE id = p_session_id;

    IF v_should_ban THEN
      UPDATE public.profiles SET status = 'banned' WHERE id = v_user_id;
    END IF;

    RETURN jsonb_build_object('success', false, 'reference_code', v_opaque_error);
  END IF;

  v_elapsed_seconds := floor(extract(epoch from (now() - v_session.start_time)));
  v_min_seconds := v_session.min_duration_seconds;

  IF v_elapsed_seconds < v_min_seconds THEN
    UPDATE public.minigame_sessions SET is_flagged = true WHERE id = p_session_id;

    IF v_should_ban THEN
      UPDATE public.profiles SET status = 'banned' WHERE id = v_user_id;
    END IF;

    INSERT INTO public.admin_alerts (type, user_id, clue_id, session_id, payload)
    VALUES (
      'minigame_too_fast',
      v_user_id,
      v_session.clue_id,
      v_session.id,
      jsonb_build_object(
        'elapsed_seconds', v_elapsed_seconds,
        'min_duration_seconds', v_min_seconds,
        'ip_hash', coalesce(p_ip_hash, v_session.ip_hash),
        'past_flags_detected', v_past_flags,
        'action_taken', CASE WHEN v_should_ban THEN 'banned_permanently' ELSE 'warned' END
      )
    );

    RETURN jsonb_build_object(
      'success', false,
      'error', CASE WHEN v_should_ban THEN 'TOO_FAST_BANNED' ELSE 'TOO_FAST_WARNING' END,
      'flagged', true,
      'elapsed_seconds', v_elapsed_seconds,
      'min_duration_seconds', v_min_seconds,
      'reference_code', v_opaque_error
    );
  END IF;

  UPDATE public.minigame_sessions
  SET is_completed = true, is_flagged = false, ip_hash = coalesce(p_ip_hash, v_session.ip_hash)
  WHERE id = p_session_id;

  PERFORM public.set_transaction_auth_uid(v_user_id);
  v_response := public.submit_clue_answer(v_session.clue_id, coalesce(p_answer, ''));

  RETURN jsonb_build_object(
    'success',        true,
    'coins_earned',   (v_response->>'coins_earned')::int,
    'new_balance',    (v_response->>'new_balance')::int,
    'raceCompleted',  COALESCE((v_response->>'raceCompleted')::boolean, false),
    'eventId',        v_response->>'eventId'
  );
END;
$function$;

DROP FUNCTION IF EXISTS public.admin_skip_clue(bigint);

CREATE OR REPLACE FUNCTION public.admin_skip_clue(p_clue_id bigint, p_user_id uuid DEFAULT NULL)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $function$
DECLARE
  v_user_id uuid;
BEGIN
  v_user_id := public.resolve_acting_user_id(p_user_id);
  IF v_user_id IS NULL OR NOT public.is_admin(v_user_id) THEN
    RETURN jsonb_build_object('success', false, 'error', 'Forbidden: admin only');
  END IF;

  PERFORM public.set_transaction_auth_uid(v_user_id);
  RETURN public.skip_clue_rpc(p_clue_id);
END;
$function$;

DROP FUNCTION IF EXISTS public.get_minigame_block_status(text);

CREATE OR REPLACE FUNCTION public.get_minigame_block_status(p_ip_hash text DEFAULT NULL, p_user_id uuid DEFAULT NULL)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $function$
DECLARE
  v_user_id uuid;
  v_profile_status text;
BEGIN
  v_user_id := public.resolve_acting_user_id(p_user_id);
  IF v_user_id IS NULL THEN
    RETURN jsonb_build_object('blocked', false, 'reason', 'Unauthorized');
  END IF;

  SELECT status INTO v_profile_status FROM public.profiles WHERE id = v_user_id;

  RETURN jsonb_build_object(
    'blocked', v_profile_status = 'banned',
    'reason', CASE WHEN v_profile_status = 'banned' THEN 'banned_permanently' ELSE NULL END
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.start_minigame(bigint, integer, text, text, text, uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.set_minigame_challenge(uuid, text, text, uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.verify_and_complete_minigame(uuid, text, jsonb, text, boolean, uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.admin_skip_clue(bigint, uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.get_minigame_block_status(text, uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.start_minigame(bigint, integer, text, text, text, uuid) TO service_role;
GRANT EXECUTE ON FUNCTION public.set_minigame_challenge(uuid, text, text, uuid) TO service_role;
GRANT EXECUTE ON FUNCTION public.verify_and_complete_minigame(uuid, text, jsonb, text, boolean, uuid) TO service_role;
GRANT EXECUTE ON FUNCTION public.admin_skip_clue(bigint, uuid) TO service_role;
GRANT EXECUTE ON FUNCTION public.get_minigame_block_status(text, uuid) TO service_role;

DROP TRIGGER IF EXISTS minigame_flag_threshold_trigger ON public.minigame_sessions;
DROP FUNCTION IF EXISTS public.handle_minigame_flag_threshold();

ALTER TABLE public.withdrawal_requests DROP CONSTRAINT IF EXISTS withdrawal_requests_status_check;
ALTER TABLE public.withdrawal_requests
  ADD CONSTRAINT withdrawal_requests_status_check
  CHECK (status = ANY (ARRAY['pending'::text, 'processing'::text, 'completed'::text, 'failed'::text]));

CREATE OR REPLACE FUNCTION public.mark_withdrawal_processing(p_request_id uuid)
RETURNS boolean
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $function$
DECLARE
  v_user_id uuid;
BEGIN
  UPDATE public.withdrawal_requests
  SET status = 'processing', updated_at = now()
  WHERE id = p_request_id AND status = 'pending'
  RETURNING user_id INTO v_user_id;

  IF v_user_id IS NULL THEN
    RETURN false;
  END IF;

  UPDATE public.wallet_ledger
  SET metadata = jsonb_set(COALESCE(metadata, '{}'::jsonb), '{status}', '"processing"', true)
  WHERE user_id = v_user_id
    AND (metadata->>'request_id') = p_request_id::text
    AND (metadata->>'type') = 'withdrawal';

  RETURN true;
END;
$function$;

REVOKE ALL ON FUNCTION public.mark_withdrawal_processing(uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.mark_withdrawal_processing(uuid) TO service_role;

CREATE OR REPLACE FUNCTION public.mark_withdrawal_completed(p_request_id uuid, p_provider_data jsonb)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $function$
DECLARE
  v_req record;
  v_stripe_email text;
BEGIN
  IF NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_admin(auth.uid())) THEN
    RAISE EXCEPTION 'Solo un administrador puede completar retiros'
      USING ERRCODE = '42501';
  END IF;

  SELECT * INTO v_req
  FROM public.withdrawal_requests
  WHERE id = p_request_id
  FOR UPDATE;

  IF v_req.id IS NULL THEN
    RAISE EXCEPTION 'Solicitud de retiro no encontrada';
  END IF;

  IF v_req.status NOT IN ('pending', 'processing') THEN
    RAISE EXCEPTION 'Solo se pueden completar solicitudes en estado "pending" o "processing" (Estado actual: %)', v_req.status;
  END IF;

  IF v_req.gateway = 'stripe' THEN
    v_stripe_email := (v_req.provider_data ->> 'stripe_email');
    IF v_stripe_email IS NULL OR v_stripe_email = '' THEN
      RAISE EXCEPTION 'No se encontro un correo de Stripe para realizar la referencia del pago';
    END IF;
  END IF;

  UPDATE public.withdrawal_requests
  SET
    status = 'completed',
    provider_data = COALESCE(provider_data, '{}'::jsonb) || COALESCE(p_provider_data, '{}'::jsonb),
    updated_at = now()
  WHERE id = p_request_id;

  IF NOT EXISTS (SELECT 1 FROM public.payment_transactions WHERE order_id = p_request_id::text) THEN
    INSERT INTO public.payment_transactions (user_id, order_id, amount, currency, status, provider_data, type)
    VALUES (v_req.user_id, p_request_id::text, v_req.amount_usd, 'USD', 'completed', p_provider_data, 'WITHDRAWAL');
  ELSE
    UPDATE public.payment_transactions
    SET status = 'completed', updated_at = now()
    WHERE order_id = p_request_id::text;
  END IF;

  UPDATE public.wallet_ledger
  SET metadata = jsonb_set(COALESCE(metadata, '{}'::jsonb), '{status}', '"completed"', true)
  WHERE user_id = v_req.user_id AND (metadata->>'request_id') = p_request_id::text;

  RETURN jsonb_build_object(
    'success', true,
    'message', 'Retiro completado exitosamente'
  );
END;
$function$;

CREATE OR REPLACE FUNCTION public.mark_withdrawal_failed(p_request_id uuid, p_provider_data jsonb, p_refund boolean DEFAULT true)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $function$
DECLARE
  v_req record;
BEGIN
  IF NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_admin(auth.uid())) THEN
    RAISE EXCEPTION 'Solo un administrador puede rechazar retiros'
      USING ERRCODE = '42501';
  END IF;

  SELECT * INTO v_req
  FROM public.withdrawal_requests
  WHERE id = p_request_id
  FOR UPDATE;

  IF v_req.id IS NULL THEN
    RAISE EXCEPTION 'Solicitud de retiro no encontrada';
  END IF;

  IF v_req.status NOT IN ('pending', 'processing') THEN
    RAISE EXCEPTION 'Solo se pueden rechazar solicitudes en estado "pending" o "processing" (Estado actual: %)', v_req.status;
  END IF;

  UPDATE public.withdrawal_requests
  SET
    status = 'failed',
    provider_data = COALESCE(provider_data, '{}'::jsonb) || COALESCE(p_provider_data, '{}'::jsonb),
    updated_at = now()
  WHERE id = p_request_id;

  IF p_refund THEN
    UPDATE public.profiles
    SET clovers = clovers + v_req.clovers_cost
    WHERE id = v_req.user_id;

    INSERT INTO public.wallet_ledger (user_id, amount, description, metadata)
    VALUES (
      v_req.user_id,
      v_req.clovers_cost,
      'Reembolso por rechazo de retiro',
      jsonb_build_object(
        'type', 'withdrawal_refund',
        'request_id', p_request_id::text,
        'plan_id', v_req.plan_id,
        'gateway', v_req.gateway
      )
    );
  END IF;

  IF NOT EXISTS (SELECT 1 FROM public.payment_transactions WHERE order_id = p_request_id::text) THEN
    INSERT INTO public.payment_transactions (user_id, order_id, amount, currency, status, provider_data, type)
    VALUES (v_req.user_id, p_request_id::text, v_req.amount_usd, 'USD', 'failed', p_provider_data, 'WITHDRAWAL');
  ELSE
    UPDATE public.payment_transactions
    SET status = 'failed', updated_at = now()
    WHERE order_id = p_request_id::text;
  END IF;

  UPDATE public.wallet_ledger
  SET metadata = jsonb_set(COALESCE(metadata, '{}'::jsonb), '{status}', '"failed"', true)
  WHERE user_id = v_req.user_id AND (metadata->>'request_id') = p_request_id::text;

  RETURN jsonb_build_object(
    'success', true,
    'message', 'Retiro rechazado ' || CASE WHEN p_refund THEN 'y reembolsado ' ELSE '' END || 'exitosamente'
  );
END;
$function$;

CREATE OR REPLACE FUNCTION public.get_withdrawal_requests_with_profiles(p_status text DEFAULT 'all'::text)
RETURNS TABLE(id uuid, user_id uuid, plan_id uuid, payment_method_id uuid, gateway text, clovers_cost integer, amount_usd numeric, amount_ves numeric, bcv_rate numeric, status text, provider_data jsonb, created_at timestamp with time zone, name text, email text)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $function$
BEGIN
    IF NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_admin(auth.uid())) THEN
        RAISE EXCEPTION 'Forbidden: Admin role required'
          USING ERRCODE = '42501';
    END IF;

    RETURN QUERY
    SELECT
        wr.id, wr.user_id, wr.plan_id, wr.payment_method_id, wr.gateway,
        wr.clovers_cost, wr.amount_usd, wr.amount_ves, wr.bcv_rate,
        wr.status, wr.provider_data, wr.created_at,
        p.name, p.email
    FROM public.withdrawal_requests wr
    LEFT JOIN public.profiles p ON wr.user_id = p.id
    WHERE p_status = 'all'
       OR wr.status = p_status
       OR (p_status = 'pending' AND wr.status = 'processing')
    ORDER BY wr.created_at DESC;
END;
$function$;

CREATE OR REPLACE FUNCTION public.distribute_event_prizes(p_event_id uuid)
RETURNS json
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $function$
DECLARE
  v_event_record RECORD;
  v_is_private BOOLEAN;
  v_required_winners INT;
  v_paid_winners INT;
  v_private_finish_threshold INT;
  v_participant_count INT;
  v_racing_count INT;
  v_completed_count INT;
  v_race_finished BOOLEAN;
  v_caller_can_force_close BOOLEAN;
  v_total_collected NUMERIC;
  v_distributable_pot NUMERIC;
  v_commission_amount NUMERIC;
  v_treasury_user_id UUID;
  v_winners RECORD;
  v_winner_user_id UUID;
  v_prize_amount NUMERIC;
  v_rank INT;
  v_shares NUMERIC[];
  v_distribution_results JSONB[] := ARRAY[]::JSONB[];
  v_betting_result JSONB;
  v_caller_is_admin_or_service BOOLEAN;
BEGIN
  SELECT * INTO v_event_record FROM events WHERE id = p_event_id FOR UPDATE;

  IF NOT FOUND THEN
    RETURN json_build_object('success', false, 'message', 'Evento no encontrado');
  END IF;

  v_is_private := COALESCE(v_event_record.is_private, false);

  IF v_event_record.status = 'completed'
     OR EXISTS (SELECT 1 FROM prize_distributions WHERE event_id = p_event_id) THEN
    RETURN json_build_object(
      'success', true,
      'message', 'Premios ya distribuidos previamente',
      'race_completed', true,
      'already_distributed', true,
      'private', v_is_private
    );
  END IF;

  PERFORM 1 FROM game_players WHERE event_id = p_event_id FOR UPDATE;

  v_required_winners := LEAST(GREATEST(COALESCE(v_event_record.configured_winners, 1), 1), 3);

  SELECT
    COUNT(*) FILTER (WHERE status IN ('active', 'completed', 'banned', 'suspended', 'eliminated')),
    COUNT(*) FILTER (WHERE status IN ('active', 'completed')),
    COUNT(*) FILTER (WHERE status = 'completed')
  INTO v_participant_count, v_racing_count, v_completed_count
  FROM game_players
  WHERE event_id = p_event_id;

  v_caller_is_admin_or_service := COALESCE(auth.role() = 'service_role', false)
    OR COALESCE(public.is_admin(auth.uid()), false);

  IF NOT v_is_private AND v_racing_count = 0 THEN
    IF NOT v_caller_is_admin_or_service THEN
      IF v_participant_count = 0 THEN
        RETURN json_build_object('success', false, 'message', 'No hay participantes válidos');
      END IF;
      RETURN json_build_object(
        'success', false,
        'message', 'No hay jugadores elegibles (activos o completados) para repartir premios; no se cobró comisión ni se cerró el evento.'
      );
    END IF;

    UPDATE events
    SET status = 'completed',
        completed_at = NOW(),
        winner_id = NULL
    WHERE id = p_event_id;

    RETURN json_build_object(
      'success', true,
      'race_completed', true,
      'closed_without_winners', true,
      'message', 'Evento cerrado sin jugadores elegibles: no se cobró comisión ni se repartieron premios.',
      'pot', COALESCE(v_event_record.pot, 0),
      'pot_total', COALESCE(v_event_record.pot, 0),
      'distributable_pot', 0,
      'commission', 0,
      'winners_count', 0,
      'results', '[]'::json
    );
  END IF;

  IF v_is_private THEN
    v_private_finish_threshold := GREATEST(LEAST(v_required_winners, v_racing_count - 1), 1);
    v_race_finished := v_completed_count > 0
      AND (v_completed_count >= v_private_finish_threshold OR v_completed_count >= v_racing_count);
  ELSE
    v_race_finished := v_completed_count >= v_required_winners
      OR v_completed_count >= v_participant_count;
  END IF;

  v_caller_can_force_close := v_caller_is_admin_or_service
    OR (v_is_private
        AND auth.uid() IS NOT NULL
        AND v_event_record.created_by_admin_id = auth.uid()::text);

  IF NOT v_race_finished AND NOT v_caller_can_force_close THEN
    IF v_is_private THEN
      RETURN json_build_object('success', false, 'message', 'Solo el creador de la competencia puede cerrarla antes de que termine.');
    END IF;
    RETURN json_build_object('success', false, 'message', 'La carrera aún no ha terminado o no tienes permisos para forzar la distribución.');
  END IF;

  UPDATE game_players gp
  SET final_placement = ranked.pos
  FROM (
    SELECT id,
      ROW_NUMBER() OVER (
        ORDER BY CASE WHEN status = 'completed' THEN 0 ELSE 1 END,
                 CASE WHEN status = 'completed' THEN finish_time END ASC NULLS LAST,
                 completed_clues_count DESC, finish_time ASC NULLS LAST, last_active ASC NULLS LAST
      ) AS pos
    FROM game_players
    WHERE event_id = p_event_id
      AND status != 'spectator'
  ) AS ranked
  WHERE gp.id = ranked.id;

  IF v_is_private THEN
    UPDATE events
    SET status = 'completed',
        completed_at = NOW(),
        winner_id = (
          SELECT user_id FROM game_players
          WHERE event_id = p_event_id AND status IN ('completed', 'active')
          ORDER BY CASE WHEN status = 'completed' THEN 0 ELSE 1 END,
                   CASE WHEN status = 'completed' THEN finish_time END ASC NULLS LAST,
                   completed_clues_count DESC, finish_time ASC NULLS LAST, last_active ASC NULLS LAST
          LIMIT 1
        )
    WHERE id = p_event_id;

    RETURN json_build_object(
      'success', true,
      'private', true,
      'race_completed', true,
      'message', 'Competencia privada finalizada. Posiciones locales registradas; sin premios ni ranking global.'
    );
  END IF;

  v_paid_winners := LEAST(v_required_winners, v_racing_count);

  IF v_paid_winners = 1 THEN
    v_shares := ARRAY[1.0];
  ELSIF v_paid_winners = 2 THEN
    v_shares := ARRAY[0.70, 0.30];
  ELSE
    v_shares := ARRAY[0.50, 0.30, 0.20];
  END IF;

  v_total_collected := COALESCE(v_event_record.pot, 0);
  v_distributable_pot := floor(v_total_collected * 0.70);
  v_commission_amount := v_total_collected - v_distributable_pot;

  IF v_commission_amount > 0 THEN
    SELECT id INTO v_treasury_user_id FROM profiles WHERE email = 'tesoreria@maphunter.com' LIMIT 1;

    IF v_treasury_user_id IS NOT NULL THEN
      UPDATE profiles SET clovers = COALESCE(clovers, 0) + v_commission_amount WHERE id = v_treasury_user_id;

      INSERT INTO public.wallet_ledger (user_id, amount, description, metadata)
      VALUES (
        v_treasury_user_id,
        v_commission_amount,
        'Comisión Plataforma (30%): ' || v_event_record.title,
        jsonb_build_object('type', 'commission', 'event_id', p_event_id, 'pot_total', v_total_collected)
      );
    END IF;
  END IF;

  v_rank := 0;

  FOR v_winners IN
    SELECT *
    FROM game_players
    WHERE event_id = p_event_id
      AND status IN ('completed', 'active')
    ORDER BY CASE WHEN status = 'completed' THEN 0 ELSE 1 END,
             CASE WHEN status = 'completed' THEN finish_time END ASC NULLS LAST,
             completed_clues_count DESC, finish_time ASC NULLS LAST, last_active ASC NULLS LAST
    LIMIT v_paid_winners
  LOOP
    v_rank := v_rank + 1;

    IF v_rank = 1 THEN
      v_winner_user_id := v_winners.user_id;
    END IF;

    v_prize_amount := floor(v_distributable_pot * v_shares[v_rank]);

    IF v_prize_amount > 0 THEN
      UPDATE profiles
      SET clovers = COALESCE(clovers, 0) + v_prize_amount
      WHERE id = v_winners.user_id;

      INSERT INTO prize_distributions
        (event_id, user_id, position, amount, pot_total, participants_count, entry_fee, rpc_success)
      VALUES
        (p_event_id, v_winners.user_id, v_rank, v_prize_amount, v_distributable_pot, v_participant_count, COALESCE(v_event_record.entry_fee, 0), true);

      INSERT INTO public.wallet_ledger (user_id, amount, description, metadata)
      VALUES (
        v_winners.user_id,
        v_prize_amount,
        'Premio Competencia: ' || v_event_record.title || ' (Posición ' || v_rank || ')',
        jsonb_build_object('type', 'event_prize', 'event_id', p_event_id, 'rank', v_rank)
      );

      v_distribution_results := array_append(v_distribution_results, jsonb_build_object(
        'user_id', v_winners.user_id,
        'rank', v_rank,
        'amount', v_prize_amount
      ));
    END IF;
  END LOOP;

  IF v_winner_user_id IS NULL THEN
    SELECT user_id INTO v_winner_user_id
    FROM game_players
    WHERE event_id = p_event_id AND status IN ('completed', 'active')
    ORDER BY CASE WHEN status = 'completed' THEN 0 ELSE 1 END,
             CASE WHEN status = 'completed' THEN finish_time END ASC NULLS LAST,
             completed_clues_count DESC, finish_time ASC NULLS LAST, last_active ASC NULLS LAST
    LIMIT 1;
  END IF;

  IF v_winner_user_id IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM prize_distributions WHERE event_id = p_event_id) THEN
    INSERT INTO prize_distributions
      (event_id, user_id, position, amount, pot_total, participants_count, entry_fee, rpc_success)
    VALUES
      (p_event_id, v_winner_user_id, 1, 0, GREATEST(v_distributable_pot, 0), v_participant_count, COALESCE(v_event_record.entry_fee, 0), true);
  END IF;

  IF v_winner_user_id IS NOT NULL THEN
    v_betting_result := public.resolve_event_bets(p_event_id, v_winner_user_id);
  ELSE
    v_betting_result := jsonb_build_object('success', false, 'message', 'No winner found to resolve bets');
  END IF;

  UPDATE events
  SET status = 'completed',
      completed_at = NOW(),
      winner_id = v_winner_user_id
  WHERE id = p_event_id;

  RETURN json_build_object(
    'success', true,
    'race_completed', true,
    'message', CASE WHEN v_distributable_pot <= 0 THEN 'Evento finalizado sin premios (Bote 0)' ELSE NULL END,
    'pot', v_total_collected,
    'pot_total', v_total_collected,
    'distributable_pot', v_distributable_pot,
    'commission', v_commission_amount,
    'winners_count', v_rank,
    'results', v_distribution_results,
    'betting_results', v_betting_result
  );

EXCEPTION WHEN OTHERS THEN
  RETURN json_build_object('success', false, 'message', SQLERRM);
END;
$function$;

CREATE OR REPLACE FUNCTION public.register_race_finisher(p_event_id uuid, p_user_id uuid)
RETURNS json
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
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
  v_event_clue_count int;
  v_user_completed_clue_count int;
BEGIN
  IF COALESCE(auth.role(), '') <> 'service_role' THEN
    IF auth.uid() IS NULL THEN
      RETURN json_build_object('success', false, 'message', 'No autorizado');
    END IF;
    IF auth.uid() != p_user_id AND NOT public.is_admin(auth.uid()) THEN
      RETURN json_build_object('success', false, 'message', 'No autorizado: solo puedes registrar tu propia finalizacion');
    END IF;

    SELECT COUNT(*) INTO v_event_clue_count
    FROM clues
    WHERE event_id = p_event_id;

    SELECT COUNT(*) INTO v_user_completed_clue_count
    FROM user_clue_progress ucp
    JOIN clues c ON c.id = ucp.clue_id
    WHERE c.event_id = p_event_id
      AND ucp.user_id = p_user_id
      AND ucp.is_completed = true;

    IF v_event_clue_count = 0 OR v_user_completed_clue_count < v_event_clue_count THEN
      RETURN json_build_object(
        'success', false,
        'message', 'No autorizado: aun no has completado todas las pistas del evento',
        'completed_clues', v_user_completed_clue_count,
        'total_clues', v_event_clue_count
      );
    END IF;
  END IF;

  SELECT status, configured_winners, is_private
  INTO v_event_status, v_configured_winners, v_is_private
  FROM events
  WHERE id = p_event_id
  FOR UPDATE;

  IF NOT FOUND THEN
    RETURN json_build_object('success', false, 'message', 'Evento no encontrado');
  END IF;

  v_required_winners := GREATEST(COALESCE(v_configured_winners, 1), 1);

  IF COALESCE(v_is_private, false) THEN
    SELECT COUNT(*) INTO v_total_participants
    FROM game_players
    WHERE event_id = p_event_id AND status IN ('active', 'completed');

    v_required_winners := GREATEST(LEAST(v_required_winners, v_total_participants - 1), 1);
  END IF;

  SELECT status, final_placement INTO v_user_status, v_current_placement
  FROM game_players
  WHERE event_id = p_event_id AND user_id = p_user_id;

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

  IF v_user_status = 'completed' AND v_event_status != 'completed' THEN
     SELECT COUNT(*) INTO v_winners_count
     FROM game_players WHERE event_id = p_event_id AND status = 'completed';

     SELECT COUNT(*) INTO v_total_participants
     FROM game_players WHERE event_id = p_event_id AND status IN ('active', 'completed');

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

  SELECT COUNT(*) INTO v_winners_count
  FROM game_players
  WHERE event_id = p_event_id AND status = 'completed';

  IF v_winners_count >= v_required_winners THEN
     SELECT public.distribute_event_prizes(p_event_id) INTO v_distribution_result;
     RETURN json_build_object('success', false, 'message', 'Podio completo', 'race_completed', true);
  END IF;

  v_position := v_winners_count + 1;

  UPDATE game_players
  SET
    status = 'completed',
    finish_time = NOW(),
    completed_clues_count = (SELECT COUNT(*) FROM clues WHERE event_id = p_event_id),
    final_placement = v_position
  WHERE event_id = p_event_id AND user_id = p_user_id;

  SELECT COUNT(*) INTO v_total_participants
  FROM game_players
  WHERE event_id = p_event_id
  AND status IN ('active', 'completed');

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

CREATE OR REPLACE FUNCTION public.attempt_start_minigame(p_user_id uuid)
RETURNS json
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $function$
DECLARE
    v_is_playing boolean;
    v_ban_ends_at timestamptz;
    v_penalty_level int;
    v_new_ban_time timestamptz;
    v_penalty_minutes int;
BEGIN
    IF NOT public.caller_can_act_for_user(p_user_id) THEN
        RAISE EXCEPTION 'Forbidden: you can only start your own minigame'
          USING ERRCODE = '42501';
    END IF;

    SELECT is_playing, ban_ends_at, penalty_level
    INTO v_is_playing, v_ban_ends_at, v_penalty_level
    FROM profiles
    WHERE id = p_user_id;

    IF v_ban_ends_at IS NOT NULL AND v_ban_ends_at > now() THEN
        RETURN json_build_object('status', 'banned', 'ban_ends_at', v_ban_ends_at);
    END IF;

    IF v_is_playing THEN
        v_penalty_minutes := 1 * (2 ^ v_penalty_level);
        v_new_ban_time := now() + (v_penalty_minutes || ' minutes')::interval;

        UPDATE profiles
        SET is_playing = false,
            penalty_level = v_penalty_level + 1,
            ban_ends_at = v_new_ban_time
        WHERE id = p_user_id;

        RETURN json_build_object('status', 'penalized_now', 'ban_ends_at', v_new_ban_time);
    END IF;

    UPDATE profiles
    SET is_playing = true,
        ban_ends_at = null
    WHERE id = p_user_id;

    RETURN json_build_object('status', 'allowed');
END;
$function$;

CREATE OR REPLACE FUNCTION public.finish_minigame_legally(p_user_id uuid)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $function$
BEGIN
    IF NOT public.caller_can_act_for_user(p_user_id) THEN
        RAISE EXCEPTION 'Forbidden: you can only finish your own minigame'
          USING ERRCODE = '42501';
    END IF;

    UPDATE profiles
    SET is_playing = false
    WHERE id = p_user_id;
END;
$function$;

CREATE OR REPLACE FUNCTION public.generate_station_access_code(p_event_id uuid)
RETURNS text
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $function$
DECLARE
    v_code TEXT;
BEGIN
    IF NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_admin(auth.uid())) THEN
        RAISE EXCEPTION 'Forbidden: admin only'
          USING ERRCODE = '42501';
    END IF;

    v_code := 'EVT-' || upper(substr(md5(random()::text), 1, 4));

    UPDATE events SET station_access_code = NULL WHERE station_access_code = v_code AND id != p_event_id;

    UPDATE events SET station_access_code = v_code WHERE id = p_event_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Event not found with ID %', p_event_id;
    END IF;

    RETURN v_code;
END;
$function$;

CREATE OR REPLACE FUNCTION public.get_event_bets_enriched(p_event_id uuid)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $function$
DECLARE
    v_result JSONB;
BEGIN
    IF NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_admin(auth.uid())) THEN
        RAISE EXCEPTION 'Forbidden: admin only'
          USING ERRCODE = '42501';
    END IF;

    SELECT COALESCE(jsonb_agg(
        jsonb_build_object(
            'bet_id', b.id,
            'user_id', b.user_id,
            'bettor_name', COALESCE(bettor.name, 'Apostador'),
            'bettor_avatar_id', bettor.avatar_id,
            'racer_id', b.racer_id,
            'racer_name', COALESCE(racer.name, 'Participante'),
            'racer_avatar_id', racer.avatar_id,
            'amount', b.amount,
            'created_at', b.created_at
        ) ORDER BY b.created_at DESC
    ), '[]'::jsonb)
    INTO v_result
    FROM public.bets b
    LEFT JOIN public.profiles bettor ON bettor.id = b.user_id
    LEFT JOIN public.profiles racer  ON racer.id  = b.racer_id::uuid
    WHERE b.event_id = p_event_id;

    RETURN v_result;
END;
$function$;

CREATE OR REPLACE FUNCTION public.debug_betting_status(p_event_id uuid)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $function$
DECLARE
    v_event_exists BOOLEAN;
    v_betting_active BOOLEAN;
    v_ticket_price INTEGER;
    v_bet_count INTEGER;
    v_total_amount INTEGER;
    v_last_bet JSONB;
BEGIN
    IF NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_admin(auth.uid())) THEN
        RAISE EXCEPTION 'Forbidden: admin only'
          USING ERRCODE = '42501';
    END IF;

    SELECT EXISTS(SELECT 1 FROM events WHERE id = p_event_id), betting_active, bet_ticket_price
    INTO v_event_exists, v_betting_active, v_ticket_price
    FROM events WHERE id = p_event_id;

    SELECT COUNT(*), COALESCE(SUM(amount), 0)
    INTO v_bet_count, v_total_amount
    FROM bets WHERE event_id = p_event_id;

    SELECT jsonb_build_object('id', id, 'racer_id', racer_id, 'amount', amount, 'created_at', created_at)
    INTO v_last_bet
    FROM bets WHERE event_id = p_event_id ORDER BY created_at DESC LIMIT 1;

    RETURN jsonb_build_object(
        'event_exists', v_event_exists,
        'betting_active', v_betting_active,
        'ticket_price', v_ticket_price,
        'bet_count', v_bet_count,
        'total_amount', v_total_amount,
        'last_bet', v_last_bet
    );
END;
$function$;

CREATE OR REPLACE FUNCTION public.get_my_inventory_by_event(p_user_id uuid, p_event_id uuid)
RETURNS TABLE(power_id uuid, slug text, name text, quantity integer, description text, icon text, type text)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $function$
DECLARE
  v_game_player_id uuid;
BEGIN
  IF NOT public.caller_can_act_for_user(p_user_id) THEN
    RETURN;
  END IF;

  SELECT id INTO v_game_player_id
  FROM public.game_players
  WHERE user_id = p_user_id AND event_id = p_event_id;

  IF v_game_player_id IS NULL THEN
    RETURN;
  END IF;

  RETURN QUERY
  SELECT
    pp.power_id,
    p.slug,
    p.name,
    pp.quantity,
    p.description,
    p.icon,
    p.power_type
  FROM public.player_powers pp
  JOIN public.powers p ON pp.power_id = p.id
  WHERE pp.game_player_id = v_game_player_id
  AND pp.quantity > 0;
END;
$function$;

CREATE OR REPLACE FUNCTION public.get_user_event_winnings(p_event_id uuid, p_user_id uuid)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $function$
DECLARE
    v_winnings INTEGER := 0;
    v_won BOOLEAN := FALSE;
BEGIN
    IF NOT public.caller_can_act_for_user(p_user_id) THEN
        RETURN jsonb_build_object('won', false, 'amount', 0);
    END IF;

    SELECT COALESCE(SUM(amount), 0) INTO v_winnings
    FROM wallet_ledger
    WHERE user_id = p_user_id
    AND (metadata->>'type') = 'bet_payout'
    AND (metadata->>'event_id') = p_event_id::text;

    IF v_winnings > 0 THEN
        v_won := TRUE;
    END IF;

    RETURN jsonb_build_object(
        'won', v_won,
        'amount', v_winnings
    );
END;
$function$;

CREATE OR REPLACE FUNCTION public.get_user_bet_outcome(p_event_id uuid, p_user_id uuid)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $function$
DECLARE
    v_event RECORD;
    v_total_pool INTEGER := 0;
    v_total_winning_tickets INTEGER := 0;
    v_user_bets_count INTEGER := 0;
    v_user_winning_tickets INTEGER := 0;
    v_user_winnings INTEGER := 0;
    v_net_profit INTEGER := 0;
    v_commission_pct INTEGER := 0;
    v_commission INTEGER := 0;
    v_distributable INTEGER := 0;
    v_payout_per_ticket INTEGER := 0;
    v_dust INTEGER := 0;
    v_runner_commission INTEGER := 0;
    v_is_resolved BOOLEAN := FALSE;
    v_scenario TEXT := 'no_bets';
BEGIN
    IF NOT public.caller_can_act_for_user(p_user_id) THEN
        RETURN jsonb_build_object('success', false, 'message', 'Unauthorized');
    END IF;

    SELECT id, winner_id, bet_ticket_price, COALESCE(runner_bet_commission_pct, 10) AS runner_bet_commission_pct
    INTO v_event
    FROM public.events
    WHERE id = p_event_id;

    IF NOT FOUND THEN
        RETURN jsonb_build_object('success', false, 'message', 'Event not found');
    END IF;

    SELECT COALESCE(SUM(amount), 0)::INT
    INTO v_total_pool
    FROM public.bets
    WHERE event_id = p_event_id;

    SELECT COUNT(*)::INT
    INTO v_total_winning_tickets
    FROM public.bets
    WHERE event_id = p_event_id
      AND racer_id = v_event.winner_id;

    SELECT COUNT(*)::INT
    INTO v_user_winning_tickets
    FROM public.bets
    WHERE event_id = p_event_id
      AND racer_id = v_event.winner_id
      AND user_id = p_user_id;

    SELECT COUNT(*)::INT
    INTO v_user_bets_count
    FROM public.bets
    WHERE event_id = p_event_id
      AND user_id = p_user_id;

    SELECT COALESCE(SUM(amount), 0)::INT
    INTO v_user_winnings
    FROM public.wallet_ledger
    WHERE user_id = p_user_id
      AND (metadata->>'type') = 'bet_payout'
      AND (metadata->>'event_id') = p_event_id::text;

    SELECT EXISTS(
        SELECT 1
        FROM public.wallet_ledger
        WHERE (metadata->>'event_id') = p_event_id::text
          AND (metadata->>'type') IN ('bet_payout', 'runner_bet_commission')
        LIMIT 1
    )
    INTO v_is_resolved;

    SELECT COALESCE(SUM(amount), 0)::INT
    INTO v_runner_commission
    FROM public.wallet_ledger
    WHERE (metadata->>'type') = 'runner_bet_commission'
      AND (metadata->>'event_id') = p_event_id::text;

    v_commission_pct := v_event.runner_bet_commission_pct;

    IF v_total_pool = 0 THEN
        v_scenario := 'no_bets';
        v_payout_per_ticket := 0;
    ELSIF v_total_winning_tickets = 0 THEN
        v_scenario := 'house_win';
        v_payout_per_ticket := 0;
    ELSE
        v_net_profit := v_total_pool - (v_total_winning_tickets * v_event.bet_ticket_price);

        IF v_net_profit <= 0 THEN
            v_scenario := 'unanimous';
            v_payout_per_ticket := v_event.bet_ticket_price;
            v_dust := v_total_pool - (v_payout_per_ticket * v_total_winning_tickets);
        ELSE
            v_scenario := 'normal';
            v_commission := FLOOR(v_net_profit * v_commission_pct / 100.0)::INT;
            v_distributable := v_total_pool - v_commission;
            v_payout_per_ticket := FLOOR(v_distributable::NUMERIC / v_total_winning_tickets)::INT;
            v_dust := v_distributable - (v_payout_per_ticket * v_total_winning_tickets);
        END IF;
    END IF;

    RETURN jsonb_build_object(
        'success', true,
        'event_id', p_event_id,
        'winner_id', v_event.winner_id,
        'total_pool', v_total_pool,
        'total_winning_tickets', v_total_winning_tickets,
        'payout_per_ticket', v_payout_per_ticket,
        'runner_commission', v_runner_commission,
        'commission_pct', v_commission_pct,
        'user_bets_count', v_user_bets_count,
        'user_winning_tickets', v_user_winning_tickets,
        'user_winnings', v_user_winnings,
        'won', (v_user_winning_tickets > 0),
        'is_resolved', v_is_resolved,
        'scenario', v_scenario
    );

EXCEPTION WHEN OTHERS THEN
    RETURN jsonb_build_object('success', false, 'message', SQLERRM);
END;
$function$;

CREATE OR REPLACE FUNCTION public.place_bets_batch(p_event_id uuid, p_user_id uuid, p_racer_ids uuid[])
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $function$
DECLARE
    v_ticket_price INTEGER;
    v_betting_active BOOLEAN;
    v_event_status TEXT;
    v_total_cost INTEGER;
    v_racer_id UUID;
    v_count INTEGER;
    v_payment_result JSONB;
BEGIN
    IF auth.uid() IS NULL OR p_user_id IS DISTINCT FROM auth.uid() THEN
        RAISE EXCEPTION 'Security Violation: You can only place bets for yourself.';
    END IF;

    SELECT bet_ticket_price, betting_active, status
    INTO v_ticket_price, v_betting_active, v_event_status
    FROM public.events
    WHERE id = p_event_id;

    IF NOT FOUND THEN
        RETURN jsonb_build_object('success', false, 'message', 'Event not found');
    END IF;

    IF v_event_status != 'pending' THEN
        RETURN jsonb_build_object('success', false, 'message', 'Betting is only allowed while event is pending');
    END IF;

    IF v_betting_active = FALSE THEN
        RETURN jsonb_build_object('success', false, 'message', 'Betting is closed for this event');
    END IF;

    v_count := array_length(p_racer_ids, 1);
    IF v_count IS NULL OR v_count = 0 THEN
        RETURN jsonb_build_object('success', false, 'message', 'No racers selected');
    END IF;

    v_total_cost := v_ticket_price * v_count;

    v_payment_result := public.secure_clover_payment(
        p_user_id,
        v_total_cost,
        'Bet on ' || v_count || ' racers in event ' || p_event_id
    );

    IF (v_payment_result->>'success')::boolean = false THEN
        RETURN v_payment_result;
    END IF;

    FOREACH v_racer_id IN ARRAY p_racer_ids
    LOOP
        INSERT INTO public.bets (event_id, user_id, racer_id, amount)
        VALUES (p_event_id, p_user_id, v_racer_id, v_ticket_price)
        ON CONFLICT (event_id, user_id, racer_id) DO NOTHING;
    END LOOP;

    RETURN jsonb_build_object(
        'success', true,
        'message', 'Bets placed successfully',
        'total_cost', v_total_cost,
        'new_balance', (v_payment_result->>'new_balance')
    );

EXCEPTION WHEN OTHERS THEN
    RETURN jsonb_build_object('success', false, 'message', SQLERRM);
END;
$function$;

CREATE OR REPLACE FUNCTION public.redeem_merchandise_item(p_item_id uuid)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $function$
DECLARE
    v_user_id UUID := auth.uid();
    v_item_price INTEGER;
    v_user_clovers INTEGER;
    v_item_name TEXT;
    v_item_stock INTEGER;
BEGIN
    IF v_user_id IS NULL THEN
        RETURN jsonb_build_object('success', false, 'message', 'No autorizado');
    END IF;

    SELECT name, price_clovers, stock
    INTO v_item_name, v_item_price, v_item_stock
    FROM merchandise_items
    WHERE id = p_item_id AND is_available = true
    FOR UPDATE;

    IF v_item_name IS NULL THEN
        RETURN jsonb_build_object('success', false, 'message', 'Producto no encontrado o no disponible');
    END IF;

    IF v_item_stock <= 0 THEN
        RETURN jsonb_build_object('success', false, 'message', 'Lo sentimos, este producto se ha agotado');
    END IF;

    SELECT clovers INTO v_user_clovers
    FROM profiles
    WHERE id = v_user_id
    FOR UPDATE;

    IF COALESCE(v_user_clovers, 0) < v_item_price THEN
        RETURN jsonb_build_object('success', false, 'message', 'Saldo insuficiente. ¡Sigue jugando para ganar más!');
    END IF;

    UPDATE merchandise_items
    SET stock = stock - 1
    WHERE id = p_item_id;

    UPDATE profiles
    SET clovers = clovers - v_item_price
    WHERE id = v_user_id;

    INSERT INTO merchandise_redemptions (user_id, item_id, pts_paid, status)
    VALUES (v_user_id, p_item_id, v_item_price, 'pending');

    INSERT INTO wallet_ledger (user_id, amount, description, metadata)
    VALUES (
        v_user_id,
        -v_item_price,
        'Canje de producto: ' || v_item_name,
        jsonb_build_object(
            'item_id', p_item_id,
            'type', 'merchandise_redemption'
        )
    );

    RETURN jsonb_build_object(
        'success', true,
        'message', '¡Solicitud enviada! Un administrador revisará tu canje pronto.'
    );

EXCEPTION WHEN OTHERS THEN
    RETURN jsonb_build_object('success', false, 'message', 'Error interno al procesar el canje: ' || SQLERRM);
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_complete_clue(bigint, text) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.admin_credit_clovers(uuid, integer, text) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.attempt_start_minigame(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.auto_start_online_event(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.deactivate_defense(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.debug_betting_status(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.delete_private_competition(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.distribute_event_prizes(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.finish_minigame_legally(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.generate_station_access_code(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.get_admin_event_financials(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.get_auto_event_settings() FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.get_clues_with_progress(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.get_event_bets_enriched(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.get_event_betting_stats(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.get_event_participants_count(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.get_event_sponsor_pool(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.get_exchange_rate() FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.get_gateway_fee_percentage() FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.get_my_event_id() FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.get_my_event_id_secure() FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.get_my_event_ids() FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.get_my_inventory_by_event(uuid, uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.get_my_private_competitions() FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.get_user_bet_outcome(uuid, uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.get_user_event_winnings(uuid, uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.is_bcv_rate_valid() FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.is_payment_method_enabled(text, text) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.is_staff(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.join_private_event(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.place_bets_batch(uuid, uuid, uuid[]) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.record_sponsor_event(uuid, uuid, text, text) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.redeem_merchandise_item(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.register_race_finisher(uuid, uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.set_current_session_id(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.test_remove_my_ban() FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.toggle_merchandise_store(boolean) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.update_auto_event_settings(jsonb) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.use_power_mechanic(uuid, uuid, text) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.validate_station_access(text) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.verify_session_id() FROM PUBLIC, anon;

GRANT EXECUTE ON FUNCTION public.admin_complete_clue(bigint, text) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.admin_credit_clovers(uuid, integer, text) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.attempt_start_minigame(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.auto_start_online_event(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.deactivate_defense(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.debug_betting_status(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.delete_private_competition(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.distribute_event_prizes(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.finish_minigame_legally(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.generate_station_access_code(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.get_admin_event_financials(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.get_auto_event_settings() TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.get_clues_with_progress(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.get_event_bets_enriched(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.get_event_betting_stats(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.get_event_participants_count(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.get_event_sponsor_pool(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.get_exchange_rate() TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.get_gateway_fee_percentage() TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.get_my_event_id() TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.get_my_event_id_secure() TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.get_my_event_ids() TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.get_my_inventory_by_event(uuid, uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.get_my_private_competitions() TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.get_user_bet_outcome(uuid, uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.get_user_event_winnings(uuid, uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.is_bcv_rate_valid() TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.is_payment_method_enabled(text, text) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.is_staff(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.join_private_event(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.place_bets_batch(uuid, uuid, uuid[]) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.record_sponsor_event(uuid, uuid, text, text) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.redeem_merchandise_item(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.register_race_finisher(uuid, uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.set_current_session_id(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.test_remove_my_ban() TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.toggle_merchandise_store(boolean) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.update_auto_event_settings(jsonb) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.use_power_mechanic(uuid, uuid, text) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.validate_station_access(text) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.verify_session_id() TO authenticated, service_role;

REVOKE ALL ON FUNCTION public.broadcast_power(uuid, text, jsonb, uuid, integer) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.execute_combat_power(uuid, uuid, uuid, uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.use_life_steal_atomic(uuid, uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.get_game_player_id(uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.get_my_inventory(uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.broadcast_power(uuid, text, jsonb, uuid, integer) TO service_role;
GRANT EXECUTE ON FUNCTION public.execute_combat_power(uuid, uuid, uuid, uuid) TO service_role;
GRANT EXECUTE ON FUNCTION public.use_life_steal_atomic(uuid, uuid) TO service_role;
GRANT EXECUTE ON FUNCTION public.get_game_player_id(uuid) TO service_role;
GRANT EXECUTE ON FUNCTION public.get_my_inventory(uuid) TO service_role;

REVOKE ALL ON FUNCTION public.handle_event_deletion() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.handle_new_user() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.handle_user_email_update() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.log_admin_change() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.log_sensitive_profile_changes() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.process_paid_clover_order() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.sync_c_order_plan_to_ledger() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.check_online_event_room_full() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.sync_won_events_count() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.validate_clover_order_payment_method() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.rls_auto_enable() FROM PUBLIC, anon, authenticated;

GRANT EXECUTE ON FUNCTION public.is_admin(uuid) TO anon, authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.is_admin_or_staff(uuid) TO anon, authenticated, service_role;

CREATE INDEX IF NOT EXISTS wallet_ledger_user_id_idx ON public.wallet_ledger (user_id);

ALTER DEFAULT PRIVILEGES FOR ROLE postgres REVOKE EXECUTE ON FUNCTIONS FROM PUBLIC;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public REVOKE EXECUTE ON FUNCTIONS FROM anon;

NOTIFY pgrst, 'reload schema';
