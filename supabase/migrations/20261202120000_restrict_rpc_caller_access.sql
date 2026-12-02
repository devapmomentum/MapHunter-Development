CREATE OR REPLACE FUNCTION public.mark_withdrawal_completed(p_request_id uuid, p_provider_data jsonb)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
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

  IF v_req.status != 'pending' THEN
    RAISE EXCEPTION 'Solo se pueden completar solicitudes en estado "pending" (Estado actual: %)', v_req.status;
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
 SET search_path TO 'public'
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

  IF v_req.status != 'pending' THEN
    RAISE EXCEPTION 'Solo se pueden rechazar solicitudes en estado "pending" (Estado actual: %)', v_req.status;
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

CREATE OR REPLACE FUNCTION public.cancel_withdrawal_request(p_request_id uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
  v_request record;
BEGIN
  SELECT * INTO v_request
  FROM public.withdrawal_requests
  WHERE id = p_request_id
  FOR UPDATE;

  IF v_request.id IS NULL THEN
    RAISE EXCEPTION 'Solicitud no encontrada';
  END IF;

  IF v_request.user_id IS DISTINCT FROM auth.uid()
     AND COALESCE(auth.role(), '') <> 'service_role' THEN
    RAISE EXCEPTION 'No tienes permiso para cancelar esta solicitud'
      USING ERRCODE = '42501';
  END IF;

  IF v_request.status != 'pending' THEN
    RAISE EXCEPTION 'Solo se pueden cancelar solicitudes pendientes (Estado actual: %)', v_request.status;
  END IF;

  UPDATE public.withdrawal_requests
  SET
    status = 'failed',
    provider_data = COALESCE(provider_data, '{}'::jsonb) || jsonb_build_object(
      'cancellation_reason', 'Cancelado por el usuario',
      'cancelled_at', now()
    ),
    updated_at = now()
  WHERE id = p_request_id
    AND status = 'pending';

  IF NOT FOUND THEN
    RAISE EXCEPTION 'La solicitud ya no esta pendiente';
  END IF;

  UPDATE public.profiles
  SET clovers = clovers + v_request.clovers_cost
  WHERE id = v_request.user_id;

  INSERT INTO public.wallet_ledger (user_id, amount, description, metadata)
  VALUES (
    v_request.user_id,
    v_request.clovers_cost,
    'Reembolso por retiro cancelado',
    jsonb_build_object(
      'type', 'withdrawal_refund',
      'request_id', p_request_id::text,
      'original_amount_usd', v_request.amount_usd
    )
  );

  RETURN jsonb_build_object(
    'success', true,
    'message', 'Solicitud cancelada y tréboles devueltos'
  );
END;
$function$;

CREATE OR REPLACE FUNCTION public.secure_clover_payment(p_user_id uuid, p_amount bigint, p_reason text DEFAULT 'clover_payment'::text)
 RETURNS json
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
  v_current BIGINT;
  v_new BIGINT;
BEGIN
  IF auth.uid() IS NULL THEN
    IF COALESCE(auth.role(), '') <> 'service_role' THEN
      RAISE EXCEPTION 'Security Violation: Authentication required.'
        USING ERRCODE = '42501';
    END IF;
  ELSIF auth.uid() IS DISTINCT FROM p_user_id THEN
    RAISE EXCEPTION 'Security Violation: Cannot debit another user.'
      USING ERRCODE = '42501';
  END IF;

  IF p_amount IS NULL OR p_amount <= 0 THEN
    RETURN json_build_object('success', false, 'error', 'INVALID_AMOUNT');
  END IF;

  SELECT COALESCE(clovers, 0)::BIGINT INTO v_current
  FROM public.profiles
  WHERE id = p_user_id
  FOR UPDATE;

  IF v_current IS NULL THEN
    RETURN json_build_object('success', false, 'error', 'USER_NOT_FOUND');
  END IF;

  IF v_current < p_amount THEN
    RETURN json_build_object(
      'success', false,
      'error', 'INSUFFICIENT_CLOVERS',
      'current', v_current,
      'required', p_amount
    );
  END IF;

  v_new := v_current - p_amount;

  UPDATE public.profiles
  SET clovers = v_new
  WHERE id = p_user_id;

  INSERT INTO public.wallet_ledger (user_id, amount, description, metadata)
  VALUES (
    p_user_id,
    -p_amount,
    p_reason,
    jsonb_build_object('type', 'clover_payment')
  );

  RETURN json_build_object('success', true, 'new_balance', v_new);
END;
$function$;

CREATE OR REPLACE FUNCTION public.resolve_store_item_cost(
  p_event_id uuid,
  p_item_id text,
  p_requested_cost integer,
  p_is_spectator boolean
)
 RETURNS integer
 LANGUAGE plpgsql
 STABLE
 SET search_path TO 'public'
AS $function$
DECLARE
  v_store_prices jsonb;
  v_spectator_config jsonb;
  v_default_cost_text text;
  v_power_cost integer;
BEGIN
  SELECT store_prices, spectator_config
  INTO v_store_prices, v_spectator_config
  FROM public.events
  WHERE id = p_event_id;

  IF (v_store_prices->>p_item_id) IS NOT NULL THEN
    RETURN (v_store_prices->>p_item_id)::integer;
  END IF;

  IF p_is_spectator AND (v_spectator_config->>p_item_id) IS NOT NULL THEN
    RETURN (v_spectator_config->>p_item_id)::integer;
  END IF;

  IF p_requested_cost > 0 AND EXISTS (
    SELECT 1
    FROM public.mall_stores store,
         jsonb_array_elements(
           CASE WHEN jsonb_typeof(store.products) = 'array' THEN store.products ELSE '[]'::jsonb END
         ) AS store_product
    WHERE store.event_id = p_event_id
      AND jsonb_typeof(store_product) = 'object'
      AND store_product->>'id' = p_item_id
      AND store_product->>'cost' ~ '^[0-9]+$'
      AND (store_product->>'cost')::integer = p_requested_cost
  ) THEN
    RETURN p_requested_cost;
  END IF;

  SELECT value->>p_item_id INTO v_default_cost_text
  FROM public.app_config
  WHERE key = 'power_default_costs';

  IF v_default_cost_text ~ '^[0-9]+$' THEN
    RETURN v_default_cost_text::integer;
  END IF;

  SELECT cost INTO v_power_cost
  FROM public.powers
  WHERE slug = p_item_id
  LIMIT 1;

  IF v_power_cost IS NOT NULL THEN
    RETURN v_power_cost;
  END IF;

  RAISE EXCEPTION 'No server price configured for item %', p_item_id
    USING ERRCODE = '22023';
END;
$function$;

DROP FUNCTION IF EXISTS public.buy_item(uuid, uuid, text, integer, boolean);

CREATE OR REPLACE FUNCTION public.buy_item(p_user_id uuid, p_event_id uuid, p_item_id text, p_cost integer, p_is_power boolean DEFAULT true, p_game_player_id uuid DEFAULT NULL::uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
    v_game_player_id UUID;
    v_current_coins BIGINT;
    v_current_clovers BIGINT;
    v_new_balance BIGINT;
    v_power_id UUID;
    v_current_qty INT;
    v_player_status TEXT;
    v_final_cost INT;
    v_is_spectator BOOLEAN := FALSE;
BEGIN
    IF auth.uid() IS DISTINCT FROM p_user_id
       AND COALESCE(auth.role(), '') <> 'service_role' THEN
        RAISE EXCEPTION 'You can only purchase for your own account'
          USING ERRCODE = '42501';
    END IF;

    IF p_game_player_id IS NOT NULL THEN
        SELECT id, status INTO v_game_player_id, v_player_status
        FROM public.game_players
        WHERE id = p_game_player_id
          AND user_id = p_user_id
          AND event_id = p_event_id
        FOR UPDATE;
    ELSE
        SELECT id, status INTO v_game_player_id, v_player_status
        FROM public.game_players
        WHERE user_id = p_user_id AND event_id = p_event_id
        LIMIT 1
        FOR UPDATE;
    END IF;

    IF v_game_player_id IS NULL THEN
        RAISE EXCEPTION 'Player not found in this event';
    END IF;

    v_is_spectator := v_player_status IS NOT DISTINCT FROM 'spectator';

    v_final_cost := public.resolve_store_item_cost(p_event_id, p_item_id, p_cost, v_is_spectator);

    IF v_final_cost IS NULL OR v_final_cost <= 0 THEN
        RAISE EXCEPTION 'Invalid item cost for %', p_item_id
          USING ERRCODE = '22023';
    END IF;

    IF v_is_spectator THEN
        SELECT clovers INTO v_current_clovers
        FROM public.profiles
        WHERE id = p_user_id
        FOR UPDATE;

        IF v_current_clovers IS NULL THEN v_current_clovers := 0; END IF;

        IF v_current_clovers < v_final_cost THEN
            RAISE EXCEPTION 'Insufficient clovers. Required: %, Available: %', v_final_cost, v_current_clovers;
        END IF;
    ELSE
        SELECT coins INTO v_current_coins
        FROM public.game_players
        WHERE id = v_game_player_id;

        IF v_current_coins IS NULL THEN
            v_current_coins := 100;
            UPDATE public.game_players SET coins = 100 WHERE id = v_game_player_id;
        END IF;

        IF v_current_coins < v_final_cost THEN
            RAISE EXCEPTION 'Insufficient coins. Required: %, Available: %', v_final_cost, v_current_coins;
        END IF;
    END IF;

    IF p_item_id = 'extra_life' THEN
         UPDATE public.game_players
         SET lives = LEAST(lives + 1, 3)
         WHERE id = v_game_player_id;
    ELSIF p_is_power THEN
        SELECT id INTO v_power_id FROM public.powers WHERE slug = p_item_id LIMIT 1;

        IF v_power_id IS NULL THEN
            RAISE EXCEPTION 'Power not found: %', p_item_id;
        END IF;

        SELECT quantity INTO v_current_qty
        FROM public.player_powers
        WHERE game_player_id = v_game_player_id AND power_id = v_power_id
        LIMIT 1;

        IF v_current_qty IS NOT NULL THEN
             UPDATE public.player_powers
             SET quantity = quantity + 1
             WHERE game_player_id = v_game_player_id AND power_id = v_power_id;
        ELSE
             INSERT INTO public.player_powers (game_player_id, power_id, quantity)
             VALUES (v_game_player_id, v_power_id, 1);
        END IF;
    END IF;

    IF v_is_spectator THEN
       v_new_balance := v_current_clovers - v_final_cost;
       UPDATE public.profiles
       SET clovers = v_new_balance
       WHERE id = p_user_id;
    ELSE
       v_new_balance := v_current_coins - v_final_cost;
       UPDATE public.game_players
       SET coins = v_new_balance
       WHERE id = v_game_player_id;
    END IF;

    INSERT INTO public.transactions (id, game_player_id, transaction_type, coins_change, description)
    VALUES (gen_random_uuid(), v_game_player_id, 'purchase', -v_final_cost, 'Purchase ' || p_item_id || (CASE WHEN v_is_spectator THEN ' (Spec)' ELSE '' END));

    RETURN jsonb_build_object('success', true, 'new_balance', v_new_balance, 'cost_deducted', v_final_cost);
END;
$function$;

CREATE OR REPLACE FUNCTION public.buy_extra_life(p_user_id uuid, p_event_id uuid, p_cost integer)
 RETURNS integer
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
    v_game_player_id UUID;
    v_current_coins BIGINT;
    v_current_lives INT;
    v_new_lives INT;
    v_final_cost INT;
BEGIN
    IF auth.uid() IS DISTINCT FROM p_user_id
       AND COALESCE(auth.role(), '') <> 'service_role' THEN
        RAISE EXCEPTION 'You can only purchase for your own account'
          USING ERRCODE = '42501';
    END IF;

    SELECT id, coins, lives INTO v_game_player_id, v_current_coins, v_current_lives
    FROM public.game_players
    WHERE user_id = p_user_id AND event_id = p_event_id
    LIMIT 1
    FOR UPDATE;

    IF v_game_player_id IS NULL THEN
        RAISE EXCEPTION 'Player not found in this event';
    END IF;

    v_final_cost := public.resolve_store_item_cost(p_event_id, 'extra_life', p_cost, false);

    IF v_final_cost IS NULL OR v_final_cost <= 0 THEN
        RAISE EXCEPTION 'Invalid extra life cost'
          USING ERRCODE = '22023';
    END IF;

    IF v_current_coins IS NULL THEN v_current_coins := 0; END IF;

    IF v_current_coins < v_final_cost THEN
        RAISE EXCEPTION 'Insufficient funds (Event Wallet)';
    END IF;

    IF v_current_lives >= 3 THEN
        RAISE EXCEPTION 'Max lives reached';
    END IF;

    v_new_lives := v_current_lives + 1;

    UPDATE public.game_players
    SET coins = v_current_coins - v_final_cost,
        lives = v_new_lives
    WHERE id = v_game_player_id;

    INSERT INTO public.transactions (id, game_player_id, transaction_type, coins_change, description)
    VALUES (gen_random_uuid(), v_game_player_id, 'purchase', -v_final_cost, 'Purchase Extra Life');

    RETURN v_new_lives;
END;
$function$;

CREATE OR REPLACE FUNCTION public.join_online_free_event(p_user_id uuid, p_event_id uuid)
 RETURNS json
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
  v_existing_player UUID;
  v_event RECORD;
BEGIN
  IF auth.uid() IS DISTINCT FROM p_user_id
     AND COALESCE(auth.role(), '') <> 'service_role' THEN
    RAISE EXCEPTION 'You can only join events with your own account'
      USING ERRCODE = '42501';
  END IF;

  SELECT status, type, entry_fee, is_private
  INTO v_event
  FROM public.events
  WHERE id = p_event_id;

  IF NOT FOUND THEN
    RETURN json_build_object('success', false, 'error', 'EVENT_NOT_FOUND');
  END IF;

  IF v_event.type IS DISTINCT FROM 'online' THEN
    RETURN json_build_object('success', false, 'error', 'EVENT_NOT_ONLINE');
  END IF;

  IF COALESCE(v_event.entry_fee, 0) <> 0 THEN
    RETURN json_build_object('success', false, 'error', 'EVENT_NOT_FREE');
  END IF;

  IF COALESCE(v_event.is_private, false) THEN
    RETURN json_build_object('success', false, 'error', 'EVENT_IS_PRIVATE');
  END IF;

  SELECT id INTO v_existing_player
  FROM public.game_players
  WHERE user_id = p_user_id AND event_id = p_event_id AND status != 'spectator'
  LIMIT 1;

  IF v_existing_player IS NOT NULL THEN
    UPDATE public.game_requests SET status = 'approved' WHERE user_id = p_user_id AND event_id = p_event_id;
    IF NOT FOUND THEN
      INSERT INTO public.game_requests (user_id, event_id, status) VALUES (p_user_id, p_event_id, 'approved');
    END IF;

    RETURN json_build_object('success', true, 'note', 'ALREADY_PLAYER');
  END IF;

  IF v_event.status IS DISTINCT FROM 'pending' THEN
    RETURN json_build_object('success', false, 'error', 'EVENT_NOT_OPEN', 'current_status', v_event.status);
  END IF;

  UPDATE public.game_players
    SET status = 'active', lives = 3, joined_at = NOW()
    WHERE user_id = p_user_id AND event_id = p_event_id AND status = 'spectator';

  IF NOT FOUND THEN
    INSERT INTO public.game_players (user_id, event_id, status, lives, joined_at)
    VALUES (p_user_id, p_event_id, 'active', 3, NOW());
  END IF;

  UPDATE public.game_requests SET status = 'approved' WHERE user_id = p_user_id AND event_id = p_event_id;
  IF NOT FOUND THEN
    INSERT INTO public.game_requests (user_id, event_id, status) VALUES (p_user_id, p_event_id, 'approved');
  END IF;

  RETURN json_build_object('success', true);
END;
$function$;

CREATE OR REPLACE FUNCTION public.join_online_paid_event(p_user_id uuid, p_event_id uuid)
 RETURNS json
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
  v_entry_fee BIGINT;
  v_payment_result JSON;
  v_existing_player UUID;
  v_event RECORD;
BEGIN
  IF auth.uid() IS DISTINCT FROM p_user_id
     AND COALESCE(auth.role(), '') <> 'service_role' THEN
    RAISE EXCEPTION 'You can only join events with your own account'
      USING ERRCODE = '42501';
  END IF;

  SELECT status, type, entry_fee, is_private
  INTO v_event
  FROM public.events
  WHERE id = p_event_id;

  IF NOT FOUND THEN
    RETURN json_build_object('success', false, 'error', 'EVENT_NOT_FOUND');
  END IF;

  IF v_event.type IS DISTINCT FROM 'online' THEN
    RETURN json_build_object('success', false, 'error', 'EVENT_NOT_ONLINE');
  END IF;

  IF COALESCE(v_event.is_private, false) THEN
    RETURN json_build_object('success', false, 'error', 'EVENT_IS_PRIVATE');
  END IF;

  SELECT id INTO v_existing_player
  FROM public.game_players
  WHERE user_id = p_user_id AND event_id = p_event_id AND status != 'spectator'
  LIMIT 1;

  IF v_existing_player IS NOT NULL THEN
    RETURN json_build_object('success', true, 'paid', false, 'note', 'ALREADY_PLAYER');
  END IF;

  v_entry_fee := COALESCE(v_event.entry_fee, 0)::BIGINT;

  IF v_entry_fee = 0 THEN
    RETURN json_build_object('success', false, 'error', 'EVENT_IS_FREE');
  END IF;

  IF v_event.status IS DISTINCT FROM 'pending' THEN
    RETURN json_build_object('success', false, 'error', 'EVENT_NOT_OPEN', 'current_status', v_event.status);
  END IF;

  v_payment_result := public.secure_clover_payment(p_user_id, v_entry_fee, 'online_event_entry:' || p_event_id::TEXT);

  IF (v_payment_result->>'success')::BOOLEAN != true THEN
    RETURN json_build_object('success', false, 'error', 'PAYMENT_FAILED', 'payment_error', v_payment_result->>'error');
  END IF;

  UPDATE public.game_players
    SET status = 'active', lives = 3, joined_at = NOW()
    WHERE user_id = p_user_id AND event_id = p_event_id AND status = 'spectator';

  IF NOT FOUND THEN
    INSERT INTO public.game_players (user_id, event_id, status, lives, joined_at)
    VALUES (p_user_id, p_event_id, 'active', 3, NOW());
  END IF;

  UPDATE public.events SET pot = COALESCE(pot, 0) + v_entry_fee WHERE id = p_event_id;

  RETURN json_build_object(
    'success', true,
    'paid', true,
    'amount', v_entry_fee,
    'new_balance', (v_payment_result->>'new_balance')::NUMERIC
  );
END;
$function$;

CREATE OR REPLACE FUNCTION public.initialize_game_for_user(target_user_id uuid, target_event_id uuid)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
  first_clue_id bigint;
  v_is_trusted_caller boolean;
BEGIN
  v_is_trusted_caller := COALESCE(auth.role(), '') = 'service_role' OR public.is_admin(auth.uid());

  IF NOT v_is_trusted_caller THEN
    IF auth.uid() IS DISTINCT FROM target_user_id THEN
      RAISE EXCEPTION 'You can only initialize your own game'
        USING ERRCODE = '42501';
    END IF;

    IF NOT EXISTS (
         SELECT 1 FROM public.game_requests
         WHERE user_id = target_user_id
           AND event_id = target_event_id
           AND status = 'approved'
       )
       AND NOT EXISTS (
         SELECT 1 FROM public.game_players
         WHERE user_id = target_user_id
           AND event_id = target_event_id
           AND status IS DISTINCT FROM 'banned'
       ) THEN
      RAISE EXCEPTION 'You are not approved for this event'
        USING ERRCODE = '42501';
    END IF;
  END IF;

  INSERT INTO public.game_players (user_id, event_id, lives, joined_at)
  VALUES (target_user_id, target_event_id, 3, now())
  ON CONFLICT (user_id, event_id) DO UPDATE SET lives = 3;

  UPDATE public.profiles
  SET status = CASE WHEN status IN ('banned', 'suspended') THEN status ELSE 'active' END,
      is_playing = true
  WHERE id = target_user_id;

  SELECT id INTO first_clue_id FROM public.clues WHERE event_id = target_event_id ORDER BY sequence_index ASC LIMIT 1;

  IF first_clue_id IS NOT NULL THEN
    INSERT INTO public.user_clue_progress (user_id, clue_id, is_locked, is_completed)
    SELECT target_user_id, id, true, false FROM public.clues WHERE event_id = target_event_id
    ON CONFLICT (user_id, clue_id) DO NOTHING;

    UPDATE public.user_clue_progress SET is_locked = false
    WHERE user_id = target_user_id AND clue_id = first_clue_id;
  END IF;
END;
$function$;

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
  v_is_service_role boolean := COALESCE(auth.role(), '') = 'service_role';
BEGIN
  IF auth.uid() IS NULL AND NOT v_is_service_role THEN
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

  IF NOT COALESCE(v_event.is_private, false)
     AND NOT (v_is_service_role OR public.is_admin(auth.uid())) THEN
    RETURN jsonb_build_object('success', false, 'error', 'ADMIN_REQUIRED');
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

  IF COALESCE(v_event.configured_winners, 1) < 1
     OR COALESCE(v_event.configured_winners, 1) > 3 THEN
    UPDATE public.events
    SET configured_winners = LEAST(GREATEST(COALESCE(configured_winners, 1), 1), 3)
    WHERE id = p_event_id;
  END IF;

  v_required_winners := LEAST(GREATEST(COALESCE(v_event.configured_winners, 1), 1), 3);

  IF COALESCE(v_event.is_private, false) THEN
    INSERT INTO public.game_players (
      event_id, user_id, status, lives,
      completed_clues_count, is_protected, last_active
    ) VALUES (
      p_event_id, auth.uid(), 'active', 3,
      0, false, NOW()
    )
    ON CONFLICT (event_id, user_id) DO NOTHING;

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

CREATE OR REPLACE FUNCTION public.safe_reset_event(target_event_id uuid, admin_id uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
  v_event_exists  boolean;
  v_event_status  text;
  v_clue_count_before integer;
  v_clue_count_after  integer;
  v_gp_ids        uuid[];
  v_clue_ids      bigint[];
  v_deleted_progress  integer := 0;
  v_deleted_powers    integer := 0;
  v_deleted_active    integer := 0;
  v_deleted_transactions integer := 0;
  v_deleted_combat    integer := 0;
  v_deleted_bets      integer := 0;
  v_deleted_prizes    integer := 0;
  v_deleted_players   integer := 0;
  v_deleted_requests  integer := 0;
BEGIN
  IF NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_admin(auth.uid())) THEN
    RAISE EXCEPTION 'Solo un administrador puede reiniciar eventos'
      USING ERRCODE = '42501';
  END IF;

  SELECT EXISTS(SELECT 1 FROM events WHERE id = target_event_id)
    INTO v_event_exists;

  IF NOT v_event_exists THEN
    RETURN jsonb_build_object(
      'success', false,
      'error', 'EVENT_NOT_FOUND',
      'message', format('No existe un evento con id %s', target_event_id)
    );
  END IF;

  SELECT status INTO v_event_status
    FROM events WHERE id = target_event_id;

  SELECT count(*) INTO v_clue_count_before
    FROM clues WHERE event_id = target_event_id;

  SELECT array_agg(id) INTO v_gp_ids
    FROM game_players WHERE event_id = target_event_id;

  SELECT array_agg(id) INTO v_clue_ids
    FROM clues WHERE event_id = target_event_id;

  IF v_clue_ids IS NOT NULL AND array_length(v_clue_ids, 1) > 0 THEN
    DELETE FROM user_clue_progress WHERE clue_id = ANY(v_clue_ids);
    GET DIAGNOSTICS v_deleted_progress = ROW_COUNT;
  END IF;

  IF v_gp_ids IS NOT NULL AND array_length(v_gp_ids, 1) > 0 THEN
    DELETE FROM player_powers WHERE game_player_id = ANY(v_gp_ids);
    GET DIAGNOSTICS v_deleted_powers = ROW_COUNT;

    DELETE FROM transactions WHERE game_player_id = ANY(v_gp_ids);
    GET DIAGNOSTICS v_deleted_transactions = ROW_COUNT;

    DELETE FROM combat_events
      WHERE attacker_id = ANY(v_gp_ids) OR target_id = ANY(v_gp_ids);
    GET DIAGNOSTICS v_deleted_combat = ROW_COUNT;
  END IF;

  DELETE FROM active_powers WHERE event_id = target_event_id;
  GET DIAGNOSTICS v_deleted_active = ROW_COUNT;

  DELETE FROM bets WHERE event_id = target_event_id;
  GET DIAGNOSTICS v_deleted_bets = ROW_COUNT;

  DELETE FROM prize_distributions WHERE event_id = target_event_id;
  GET DIAGNOSTICS v_deleted_prizes = ROW_COUNT;

  DELETE FROM game_players WHERE event_id = target_event_id;
  GET DIAGNOSTICS v_deleted_players = ROW_COUNT;

  DELETE FROM game_requests WHERE event_id = target_event_id;
  GET DIAGNOSTICS v_deleted_requests = ROW_COUNT;

  UPDATE events
    SET status       = 'pending',
        winner_id    = NULL,
        completed_at = NULL,
        is_completed = false,
        pot          = 0
    WHERE id = target_event_id;

  SELECT count(*) INTO v_clue_count_after
    FROM clues WHERE event_id = target_event_id;

  IF v_clue_count_before <> v_clue_count_after THEN
    RAISE EXCEPTION 'INTEGRITY VIOLATION: Clue count changed from % to % during reset. Transaction rolled back.',
      v_clue_count_before, v_clue_count_after;
  END IF;

  INSERT INTO admin_audit_logs (admin_id, action_type, target_table, target_id, details)
  VALUES (
    COALESCE(auth.uid(), admin_id),
    'event_reset',
    'events',
    target_event_id,
    jsonb_build_object(
      'previous_status', v_event_status,
      'clues_preserved', v_clue_count_after,
      'deleted_progress', v_deleted_progress,
      'deleted_player_powers', v_deleted_powers,
      'deleted_active_powers', v_deleted_active,
      'deleted_transactions', v_deleted_transactions,
      'deleted_combat_events', v_deleted_combat,
      'deleted_bets', v_deleted_bets,
      'deleted_prizes', v_deleted_prizes,
      'deleted_players', v_deleted_players,
      'deleted_requests', v_deleted_requests
    )
  );

  RETURN jsonb_build_object(
    'success', true,
    'message', 'Evento reiniciado de forma segura',
    'event_id', target_event_id,
    'previous_status', v_event_status,
    'clues_preserved', v_clue_count_after,
    'summary', jsonb_build_object(
      'progress_cleared', v_deleted_progress,
      'players_removed', v_deleted_players,
      'requests_removed', v_deleted_requests,
      'powers_cleared', v_deleted_powers + v_deleted_active,
      'transactions_cleared', v_deleted_transactions,
      'combat_logs_cleared', v_deleted_combat,
      'bets_cleared', v_deleted_bets,
      'prizes_cleared', v_deleted_prizes
    )
  );
END;
$function$;

CREATE OR REPLACE FUNCTION public.toggle_event_member_ban(p_user_id uuid, p_event_id uuid, p_new_status text)
 RETURNS boolean
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
BEGIN
  IF NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_admin(auth.uid())) THEN
    RAISE EXCEPTION 'Forbidden: Admin role required'
      USING ERRCODE = '42501';
  END IF;

  BEGIN
    ALTER TABLE public.game_players DISABLE TRIGGER ALL;

    UPDATE public.game_players
    SET status = p_new_status
    WHERE user_id = p_user_id AND event_id = p_event_id;

    ALTER TABLE public.game_players ENABLE TRIGGER ALL;

    IF FOUND THEN
      RETURN TRUE;
    ELSE
      RETURN FALSE;
    END IF;
  EXCEPTION WHEN OTHERS THEN
    ALTER TABLE public.game_players ENABLE TRIGGER ALL;
    RAISE;
  END;
END;
$function$;

CREATE OR REPLACE FUNCTION public.toggle_event_member_ban_v2(p_user_id uuid, p_event_id uuid, p_new_status text)
 RETURNS boolean
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
BEGIN
  IF NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_admin(auth.uid())) THEN
    RAISE EXCEPTION 'Forbidden: Admin role required'
      USING ERRCODE = '42501';
  END IF;

  BEGIN
    ALTER TABLE public.game_players DISABLE TRIGGER USER;

    UPDATE public.game_players
    SET status = p_new_status
    WHERE user_id = p_user_id AND event_id = p_event_id;

    ALTER TABLE public.game_players ENABLE TRIGGER USER;

    IF FOUND THEN
      RETURN TRUE;
    ELSE
      RETURN FALSE;
    END IF;
  EXCEPTION WHEN OTHERS THEN
    ALTER TABLE public.game_players ENABLE TRIGGER USER;
    RAISE;
  END;
END;
$function$;

CREATE OR REPLACE FUNCTION public.get_withdrawal_requests_with_profiles(p_status text DEFAULT 'all'::text)
 RETURNS TABLE(id uuid, user_id uuid, plan_id uuid, payment_method_id uuid, gateway text, clovers_cost integer, amount_usd numeric, amount_ves numeric, bcv_rate numeric, status text, provider_data jsonb, created_at timestamp with time zone, name text, email text)
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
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
    WHERE (p_status = 'all' OR wr.status = p_status)
    ORDER BY wr.created_at DESC;
END;
$function$;

CREATE OR REPLACE FUNCTION public.lose_life(p_user_id uuid, p_event_id uuid)
 RETURNS integer
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
    current_lives integer;
    new_lives integer;
BEGIN
    IF auth.uid() IS DISTINCT FROM p_user_id
       AND NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_admin(auth.uid())) THEN
        RAISE EXCEPTION 'You can only change your own lives'
          USING ERRCODE = '42501';
    END IF;

    SELECT lives INTO current_lives
    FROM public.game_players
    WHERE event_id = p_event_id AND user_id = p_user_id
    FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Player not found (Event: %, User: %)', p_event_id, p_user_id;
    END IF;

    IF current_lives > 0 THEN
        new_lives := current_lives - 1;
    ELSE
        new_lives := 0;
    END IF;

    UPDATE public.game_players
    SET lives = new_lives,
        updated_at = now()
    WHERE event_id = p_event_id AND user_id = p_user_id;

    RETURN new_lives;
END;
$function$;

CREATE OR REPLACE FUNCTION public.reset_lives(p_user_id uuid)
 RETURNS integer
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
  v_game_player_id uuid;
BEGIN
  IF auth.uid() IS DISTINCT FROM p_user_id
     AND NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_admin(auth.uid())) THEN
    RAISE EXCEPTION 'You can only change your own lives'
      USING ERRCODE = '42501';
  END IF;

  SELECT id INTO v_game_player_id
  FROM public.game_players
  WHERE user_id = p_user_id
  ORDER BY joined_at DESC
  LIMIT 1;

  IF v_game_player_id IS NULL THEN RETURN 0; END IF;

  UPDATE public.game_players
  SET lives = 3
  WHERE id = v_game_player_id;

  RETURN 3;
END;
$function$;

CREATE OR REPLACE FUNCTION public.reset_lives(p_user_id uuid, p_event_id uuid)
 RETURNS integer
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
BEGIN
  IF auth.uid() IS DISTINCT FROM p_user_id
     AND NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_admin(auth.uid())) THEN
    RAISE EXCEPTION 'You can only change your own lives'
      USING ERRCODE = '42501';
  END IF;

  UPDATE public.game_players
  SET lives = 3
  WHERE user_id = p_user_id AND event_id = p_event_id;

  RETURN 3;
END;
$function$;

CREATE OR REPLACE FUNCTION public.update_game_progress(p_game_id uuid, p_user_id uuid, p_coins_reward integer)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
BEGIN
  IF auth.uid() IS DISTINCT FROM p_user_id
     AND NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_admin(auth.uid())) THEN
    RAISE EXCEPTION 'You can only change your own progress'
      USING ERRCODE = '42501';
  END IF;

  UPDATE public.game_players
  SET
    current_challenge_index = current_challenge_index + 1,
    coins = coins + p_coins_reward,
    updated_at = now()
  WHERE game_id = p_game_id AND user_id = p_user_id;
END;
$function$;

CREATE OR REPLACE FUNCTION public.generate_clues_for_event(target_event_id uuid, quantity integer)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
BEGIN
  IF NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_admin(auth.uid())) THEN
    RAISE EXCEPTION 'Forbidden: Admin role required'
      USING ERRCODE = '42501';
  END IF;

  INSERT INTO public.clues (event_id, sequence_index, title, description)
  SELECT
    target_event_id,
    s.i,
    'Pista ' || s.i,
    'Descripción pendiente para la pista ' || s.i
  FROM generate_series(1, quantity) AS s(i);
END;
$function$;

REVOKE ALL ON FUNCTION public.mark_withdrawal_completed(uuid, jsonb) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.mark_withdrawal_failed(uuid, jsonb, boolean) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.cancel_withdrawal_request(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.secure_clover_payment(uuid, bigint, text) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.buy_item(uuid, uuid, text, integer, boolean, uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.buy_extra_life(uuid, uuid, integer) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.join_online_free_event(uuid, uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.join_online_paid_event(uuid, uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.initialize_game_for_user(uuid, uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.start_event(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.safe_reset_event(uuid, uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.toggle_ban(uuid, text) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.toggle_event_member_ban(uuid, uuid, text) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.toggle_event_member_ban_v2(uuid, uuid, text) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.get_withdrawal_requests_with_profiles(text) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.lose_life(uuid, uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.reset_lives(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.reset_lives(uuid, uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.update_game_progress(uuid, uuid, integer) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.generate_clues_for_event(uuid, integer) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.start_minigame(bigint, integer, text, text, text) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.set_minigame_challenge(uuid, text, text) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.verify_and_complete_minigame(uuid, text, jsonb, text, boolean) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.admin_skip_clue(bigint) FROM PUBLIC, anon;

GRANT EXECUTE ON FUNCTION public.mark_withdrawal_completed(uuid, jsonb) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.mark_withdrawal_failed(uuid, jsonb, boolean) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.cancel_withdrawal_request(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.secure_clover_payment(uuid, bigint, text) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.buy_item(uuid, uuid, text, integer, boolean, uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.buy_extra_life(uuid, uuid, integer) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.join_online_free_event(uuid, uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.join_online_paid_event(uuid, uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.initialize_game_for_user(uuid, uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.start_event(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.safe_reset_event(uuid, uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.toggle_ban(uuid, text) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.toggle_event_member_ban(uuid, uuid, text) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.toggle_event_member_ban_v2(uuid, uuid, text) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.get_withdrawal_requests_with_profiles(text) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.lose_life(uuid, uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.reset_lives(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.reset_lives(uuid, uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.update_game_progress(uuid, uuid, integer) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.generate_clues_for_event(uuid, integer) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.start_minigame(bigint, integer, text, text, text) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.set_minigame_challenge(uuid, text, text) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.verify_and_complete_minigame(uuid, text, jsonb, text, boolean) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.admin_skip_clue(bigint) TO authenticated, service_role;

REVOKE ALL ON FUNCTION public.resolve_store_item_cost(uuid, text, integer, boolean) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.mark_withdrawal_pending(uuid, jsonb) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.finish_race_and_distribute(uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.approve_and_pay_event_entry(uuid, uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.resolve_event_bets(uuid, uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.submit_clue_answer(bigint, text) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.skip_clue_rpc(bigint) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.add_clovers(uuid, integer) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.increment_clue_count(uuid, uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.generate_station_token(uuid, bigint) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.consume_station_token(text) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.cleanup_expired_defenses() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.cleanup_expired_powers() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.cleanup_expired_pending_online_events() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.trigger_bcv_update() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.trigger_auto_online_event() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.reset_competition_final_v3(uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.reset_competition_final_v4(uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.reset_competition_nuclear(uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.purge_expired_minigame_sessions() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.delete_expired_private_competitions() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.start_minigame(bigint, integer) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.start_minigame(bigint, integer, text) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.verify_and_complete_minigame(uuid, text, jsonb) FROM PUBLIC, anon, authenticated;

GRANT EXECUTE ON FUNCTION public.resolve_store_item_cost(uuid, text, integer, boolean) TO service_role;
GRANT EXECUTE ON FUNCTION public.mark_withdrawal_pending(uuid, jsonb) TO service_role;
GRANT EXECUTE ON FUNCTION public.finish_race_and_distribute(uuid) TO service_role;
GRANT EXECUTE ON FUNCTION public.approve_and_pay_event_entry(uuid, uuid) TO service_role;
GRANT EXECUTE ON FUNCTION public.resolve_event_bets(uuid, uuid) TO service_role;
GRANT EXECUTE ON FUNCTION public.submit_clue_answer(bigint, text) TO service_role;
GRANT EXECUTE ON FUNCTION public.skip_clue_rpc(bigint) TO service_role;
GRANT EXECUTE ON FUNCTION public.add_clovers(uuid, integer) TO service_role;
GRANT EXECUTE ON FUNCTION public.increment_clue_count(uuid, uuid) TO service_role;
GRANT EXECUTE ON FUNCTION public.generate_station_token(uuid, bigint) TO service_role;
GRANT EXECUTE ON FUNCTION public.consume_station_token(text) TO service_role;
GRANT EXECUTE ON FUNCTION public.cleanup_expired_defenses() TO service_role;
GRANT EXECUTE ON FUNCTION public.cleanup_expired_powers() TO service_role;
GRANT EXECUTE ON FUNCTION public.cleanup_expired_pending_online_events() TO service_role;
GRANT EXECUTE ON FUNCTION public.trigger_bcv_update() TO service_role;
GRANT EXECUTE ON FUNCTION public.trigger_auto_online_event() TO service_role;
GRANT EXECUTE ON FUNCTION public.reset_competition_final_v3(uuid) TO service_role;
GRANT EXECUTE ON FUNCTION public.reset_competition_final_v4(uuid) TO service_role;
GRANT EXECUTE ON FUNCTION public.reset_competition_nuclear(uuid) TO service_role;
GRANT EXECUTE ON FUNCTION public.purge_expired_minigame_sessions() TO service_role;
GRANT EXECUTE ON FUNCTION public.delete_expired_private_competitions() TO service_role;
GRANT EXECUTE ON FUNCTION public.start_minigame(bigint, integer) TO service_role;
GRANT EXECUTE ON FUNCTION public.start_minigame(bigint, integer, text) TO service_role;
GRANT EXECUTE ON FUNCTION public.verify_and_complete_minigame(uuid, text, jsonb) TO service_role;

DROP POLICY IF EXISTS "Users can create orders" ON public.clover_orders;
DROP POLICY IF EXISTS "Users can cancel their own orders" ON public.clover_orders;

ALTER VIEW public.admin_stripe_orders SET (security_invoker = true);
REVOKE ALL ON public.admin_stripe_orders FROM anon, authenticated;
GRANT SELECT ON public.admin_stripe_orders TO service_role;

DROP POLICY IF EXISTS "Public Access" ON storage.objects;
DROP POLICY IF EXISTS events_images_public_read ON storage.objects;
DROP POLICY IF EXISTS events_images_admin_insert ON storage.objects;
DROP POLICY IF EXISTS events_images_admin_update ON storage.objects;
DROP POLICY IF EXISTS events_images_admin_delete ON storage.objects;

CREATE POLICY events_images_public_read ON storage.objects
  FOR SELECT
  USING (bucket_id = 'events-images');

CREATE POLICY events_images_admin_insert ON storage.objects
  FOR INSERT TO authenticated
  WITH CHECK (bucket_id = 'events-images' AND public.is_admin(auth.uid()));

CREATE POLICY events_images_admin_update ON storage.objects
  FOR UPDATE TO authenticated
  USING (bucket_id = 'events-images' AND public.is_admin(auth.uid()))
  WITH CHECK (bucket_id = 'events-images' AND public.is_admin(auth.uid()));

CREATE POLICY events_images_admin_delete ON storage.objects
  FOR DELETE TO authenticated
  USING (bucket_id = 'events-images' AND public.is_admin(auth.uid()));
