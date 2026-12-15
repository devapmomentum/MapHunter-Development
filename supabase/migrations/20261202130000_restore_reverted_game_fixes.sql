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

  v_required_winners := LEAST(GREATEST(COALESCE(v_event_record.configured_winners, 1), 1), 3);

  SELECT
    COUNT(*) FILTER (WHERE status IN ('active', 'completed', 'banned', 'suspended', 'eliminated')),
    COUNT(*) FILTER (WHERE status IN ('active', 'completed')),
    COUNT(*) FILTER (WHERE status = 'completed')
  INTO v_participant_count, v_racing_count, v_completed_count
  FROM game_players
  WHERE event_id = p_event_id;

  IF NOT v_is_private AND v_participant_count = 0 THEN
    RETURN json_build_object('success', false, 'message', 'No hay participantes válidos');
  END IF;

  IF v_is_private THEN
    v_private_finish_threshold := GREATEST(LEAST(v_required_winners, v_racing_count - 1), 1);
    v_race_finished := v_completed_count > 0
      AND (v_completed_count >= v_private_finish_threshold OR v_completed_count >= v_racing_count);
  ELSE
    v_race_finished := v_completed_count >= v_required_winners
      OR v_completed_count >= v_participant_count;
  END IF;

  v_caller_can_force_close := COALESCE(auth.role() = 'service_role', false)
    OR COALESCE(public.is_admin(auth.uid()), false)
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
          WHERE event_id = p_event_id AND status != 'spectator'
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
    WHERE event_id = p_event_id AND status != 'spectator'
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

CREATE OR REPLACE FUNCTION public.get_clues_with_progress(p_event_id uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path = public
AS $function$
DECLARE
    v_user_id UUID;
    v_result JSONB := '[]'::JSONB;
    v_clue RECORD;
    v_progress JSONB;
    v_progress_map JSONB;
    v_prev_completed BOOLEAN := TRUE;
    v_is_completed BOOLEAN;
    v_is_locked BOOLEAN;
BEGIN
    v_user_id := auth.uid();
    IF v_user_id IS NULL THEN
        RETURN '[]'::JSONB;
    END IF;

    SELECT jsonb_object_agg(
        ucp.clue_id::text,
        jsonb_build_object(
            'is_completed', ucp.is_completed,
            'is_locked', ucp.is_locked,
            'assigned_puzzle_type', ucp.assigned_puzzle_type
        )
    )
    INTO v_progress_map
    FROM user_clue_progress ucp
    JOIN clues c ON c.id = ucp.clue_id
    WHERE ucp.user_id = v_user_id
      AND c.event_id = p_event_id;

    FOR v_clue IN
        SELECT
            c.id,
            c.event_id,
            c.sequence_index,
            c.title,
            c.description,
            c.hint,
            c.type,
            c.puzzle_type,
            c.minigame_url,
            c.riddle_question,
            c.xp_reward,
            c.created_at,
            c.latitude,
            c.longitude
        FROM clues c
        WHERE c.event_id = p_event_id
        ORDER BY c.sequence_index ASC
    LOOP
        v_progress := NULL;
        IF v_progress_map IS NOT NULL AND v_progress_map ? v_clue.id::text THEN
            v_progress := v_progress_map -> v_clue.id::text;
        END IF;

        v_is_completed := COALESCE((v_progress->>'is_completed')::BOOLEAN, FALSE);
        v_is_locked := COALESCE((v_progress->>'is_locked')::BOOLEAN, NOT v_prev_completed);

        IF v_is_locked THEN
            v_is_completed := FALSE;
        END IF;

        v_result := v_result || jsonb_build_object(
            'id', v_clue.id,
            'event_id', v_clue.event_id,
            'sequence_index', v_clue.sequence_index,
            'title', v_clue.title,
            'description', v_clue.description,
            'hint', v_clue.hint,
            'type', v_clue.type,
            'puzzle_type', COALESCE(v_progress->>'assigned_puzzle_type', v_clue.puzzle_type),
            'minigame_url', v_clue.minigame_url,
            'riddle_question', v_clue.riddle_question,
            'xp_reward', v_clue.xp_reward,
            'created_at', v_clue.created_at,
            'latitude', v_clue.latitude,
            'longitude', v_clue.longitude,
            'is_completed', v_is_completed,
            'isCompleted', v_is_completed,
            'is_locked', v_is_locked,
            'assigned_puzzle_type', v_progress->>'assigned_puzzle_type'
        );

        v_prev_completed := v_is_completed;
    END LOOP;

    RETURN v_result;
END;
$function$;

CREATE OR REPLACE FUNCTION public.verify_and_complete_minigame(
  p_session_id uuid,
  p_answer text DEFAULT '',
  p_result jsonb DEFAULT '{}'::jsonb,
  p_ip_hash text DEFAULT NULL,
  p_challenge_valid boolean DEFAULT false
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
  v_user_id := auth.uid();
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

DROP FUNCTION IF EXISTS public.create_withdrawal_request(uuid, uuid, uuid);

CREATE OR REPLACE FUNCTION public.create_withdrawal_request(
  p_user_id uuid,
  p_plan_id uuid,
  p_payment_method_id text DEFAULT NULL
) RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $function$
DECLARE
  v_plan record;
  v_is_stripe_connected_account boolean;
  v_stripe_connect_id text;
  v_stripe_onboarding_completed boolean;
  v_payment_method_id uuid;
  v_payment_method_type text;
  v_bank_code text;
  v_dni text;
  v_phone_number text;
  v_payment_identifier text;
  v_current_clovers numeric;
  v_bcv_rate numeric;
  v_rate_updated_at timestamptz;
  v_amount_ves numeric;
  v_gateway text;
  v_provider_data jsonb;
  v_request_id uuid;
BEGIN
  IF p_user_id IS NULL THEN
    RAISE EXCEPTION 'Missing user id';
  END IF;

  IF auth.role() IS DISTINCT FROM 'service_role'
     AND (auth.uid() IS NULL OR auth.uid() IS DISTINCT FROM p_user_id) THEN
    RAISE EXCEPTION 'Unauthorized';
  END IF;

  SELECT id, name, amount, price, is_active, type
  INTO v_plan
  FROM transaction_plans
  WHERE id = p_plan_id AND type = 'withdraw'
  LIMIT 1;

  IF v_plan.id IS NULL THEN
    RAISE EXCEPTION 'Plan de retiro no encontrado';
  END IF;

  IF v_plan.is_active IS DISTINCT FROM true THEN
    RAISE EXCEPTION 'El plan de retiro seleccionado no esta disponible';
  END IF;

  v_is_stripe_connected_account := p_payment_method_id IS NOT DISTINCT FROM 'stripe_connected_account';

  IF v_is_stripe_connected_account THEN
    SELECT stripe_connect_id, stripe_onboarding_completed
    INTO v_stripe_connect_id, v_stripe_onboarding_completed
    FROM profiles
    WHERE id = p_user_id;

    IF v_stripe_connect_id IS NULL OR v_stripe_onboarding_completed IS NOT TRUE THEN
      RAISE EXCEPTION 'Cuenta de Stripe no vinculada o verificada';
    END IF;

    v_gateway := 'stripe';
  ELSE
    IF NULLIF(btrim(p_payment_method_id), '') IS NULL THEN
      SELECT id, type, bank_code, dni, phone_number, identifier
      INTO v_payment_method_id, v_payment_method_type, v_bank_code, v_dni, v_phone_number, v_payment_identifier
      FROM user_payment_methods
      WHERE user_id = p_user_id
      ORDER BY is_default DESC, created_at DESC
      LIMIT 1;
    ELSIF btrim(p_payment_method_id) ~* '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$' THEN
      SELECT id, type, bank_code, dni, phone_number, identifier
      INTO v_payment_method_id, v_payment_method_type, v_bank_code, v_dni, v_phone_number, v_payment_identifier
      FROM user_payment_methods
      WHERE id = btrim(p_payment_method_id)::uuid AND user_id = p_user_id
      LIMIT 1;
    END IF;

    IF v_payment_method_id IS NULL THEN
      RAISE EXCEPTION 'Metodo de pago no encontrado. Por favor agrega uno primero.';
    END IF;

    v_gateway := COALESCE(v_payment_method_type, 'pago_movil');
  END IF;

  IF NOT public.is_payment_method_enabled('withdrawal'::text, v_gateway) THEN
    RAISE EXCEPTION 'Metodo de retiro deshabilitado: %', v_gateway;
  END IF;

  IF v_gateway = 'pago_movil' THEN
    SELECT (value)::numeric, updated_at
    INTO v_bcv_rate, v_rate_updated_at
    FROM app_config
    WHERE key = 'bcv_exchange_rate'
    ORDER BY updated_at DESC
    LIMIT 1;

    IF v_bcv_rate IS NULL OR v_bcv_rate <= 0 THEN
      RAISE EXCEPTION 'Tasa de cambio BCV no disponible';
    END IF;

    IF v_rate_updated_at IS NULL OR (now() - v_rate_updated_at) > interval '26 hours' THEN
      RAISE EXCEPTION 'Tasa de cambio desactualizada';
    END IF;

    v_amount_ves := v_plan.price * v_bcv_rate;
  ELSE
    v_bcv_rate := NULL;
    v_amount_ves := NULL;
  END IF;

  IF v_is_stripe_connected_account THEN
    v_provider_data := jsonb_build_object('automated', true, 'stripe_connect_id', v_stripe_connect_id);
  ELSE
    v_provider_data := jsonb_build_object(
      'bank_code', v_bank_code,
      'dni', v_dni,
      'phone_number', v_phone_number,
      'stripe_email', CASE WHEN v_gateway = 'stripe' THEN v_payment_identifier ELSE NULL END,
      'paypal_email', CASE WHEN v_gateway = 'paypal' THEN v_payment_identifier ELSE NULL END
    );
  END IF;

  SELECT clovers INTO v_current_clovers
  FROM profiles
  WHERE id = p_user_id
  FOR UPDATE;

  IF v_current_clovers IS NULL OR v_current_clovers < v_plan.amount THEN
    RAISE EXCEPTION 'Saldo insuficiente de tréboles';
  END IF;

  UPDATE profiles
  SET clovers = clovers - v_plan.amount
  WHERE id = p_user_id AND clovers >= v_plan.amount;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Saldo insuficiente de tréboles';
  END IF;

  INSERT INTO public.withdrawal_requests (
    user_id,
    plan_id,
    payment_method_id,
    gateway,
    clovers_cost,
    amount_usd,
    amount_ves,
    bcv_rate,
    status,
    provider_data
  ) VALUES (
    p_user_id,
    v_plan.id,
    v_payment_method_id,
    v_gateway,
    v_plan.amount,
    v_plan.price,
    v_amount_ves,
    v_bcv_rate,
    'pending',
    v_provider_data
  )
  RETURNING id INTO v_request_id;

  INSERT INTO wallet_ledger (user_id, amount, description, metadata)
  VALUES (
    p_user_id,
    -v_plan.amount,
    'Retiro solicitado: ' || v_plan.name,
    jsonb_build_object(
      'type', 'withdrawal',
      'status', 'pending',
      'request_id', v_request_id::text,
      'plan_id', v_plan.id,
      'plan_name', v_plan.name,
      'gateway', v_gateway,
      'clovers_cost', v_plan.amount,
      'amount_usd', v_plan.price,
      'amount_ves', v_amount_ves,
      'bcv_rate', v_bcv_rate
    )
  );

  RETURN jsonb_build_object(
    'request_id', v_request_id,
    'gateway', v_gateway,
    'amount_usd', v_plan.price,
    'amount_ves', v_amount_ves,
    'clovers_cost', v_plan.amount,
    'status', 'pending',
    'bank_code', v_bank_code,
    'dni', v_dni,
    'phone_number', v_phone_number,
    'stripe_email', CASE WHEN v_gateway IN ('stripe', 'paypal') THEN v_payment_identifier ELSE NULL END,
    'paypal_email', CASE WHEN v_gateway = 'paypal' THEN v_payment_identifier ELSE NULL END
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.create_withdrawal_request(uuid, uuid, text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.create_withdrawal_request(uuid, uuid, text) TO authenticated, service_role;

NOTIFY pgrst, 'reload schema';
