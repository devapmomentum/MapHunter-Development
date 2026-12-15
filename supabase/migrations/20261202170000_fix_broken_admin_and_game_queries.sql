CREATE OR REPLACE FUNCTION public.admin_set_user_role(p_user_id uuid, p_role text)
 RETURNS text
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path = public
AS $function$
DECLARE
  v_caller_role text;
  v_target_current_role text;
  v_remaining_admins integer;
BEGIN
  SELECT role INTO v_caller_role FROM public.profiles WHERE id = auth.uid();

  IF COALESCE(auth.role(), '') IS DISTINCT FROM 'service_role'
     AND v_caller_role IS DISTINCT FROM 'admin' THEN
    RAISE EXCEPTION 'Forbidden: Admin role required' USING ERRCODE = '42501';
  END IF;

  IF p_role IS NULL OR p_role NOT IN ('user', 'admin', 'user_staff') THEN
    RAISE EXCEPTION 'Invalid role: %', COALESCE(p_role, 'NULL') USING ERRCODE = '22023';
  END IF;

  SELECT role INTO v_target_current_role
  FROM public.profiles
  WHERE id = p_user_id
  FOR UPDATE;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'User not found' USING ERRCODE = 'P0002';
  END IF;

  IF v_target_current_role = 'admin' AND p_role IS DISTINCT FROM 'admin' THEN
    PERFORM 1 FROM public.profiles WHERE role = 'admin' ORDER BY id FOR UPDATE;

    SELECT count(*) INTO v_remaining_admins
    FROM public.profiles
    WHERE role = 'admin' AND id IS DISTINCT FROM p_user_id;

    IF v_remaining_admins = 0 THEN
      RAISE EXCEPTION 'Cannot remove the last admin' USING ERRCODE = '42501';
    END IF;
  END IF;

  UPDATE public.profiles SET role = p_role WHERE id = p_user_id;

  RETURN p_role;
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_set_user_role(uuid, text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_set_user_role(uuid, text) TO authenticated, service_role;

CREATE OR REPLACE FUNCTION public.get_admin_event_financials(p_event_id uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path = public
AS $function$
DECLARE
    v_event RECORD;
    v_podium JSONB;
    v_bettors JSONB;
    v_betting_pot BIGINT;
BEGIN
    IF COALESCE(public.is_admin(auth.uid()), false) IS DISTINCT FROM true THEN
        RETURN jsonb_build_object('success', false, 'message', 'Unauthorized');
    END IF;

    SELECT pot, configured_winners, winner_id, title
    INTO v_event
    FROM events WHERE id = p_event_id;

    IF NOT FOUND THEN
        RETURN jsonb_build_object('success', false, 'message', 'Event not found');
    END IF;

    SELECT COALESCE(jsonb_agg(
        jsonb_build_object(
            'user_id', pd.user_id,
            'name', COALESCE(pr.name, 'Usuario'),
            'avatar_id', pr.avatar_id,
            'rank', pd.position,
            'amount', pd.amount,
            'commission', COALESCE(comm.total_commission, 0)
        ) ORDER BY pd.position
    ), '[]'::jsonb)
    INTO v_podium
    FROM prize_distributions pd
    LEFT JOIN profiles pr ON pr.id = pd.user_id
    LEFT JOIN (
        SELECT wl.user_id, SUM(wl.amount)::INT AS total_commission
        FROM wallet_ledger wl
        WHERE wl.metadata->>'type' = 'runner_bet_commission'
          AND wl.metadata->>'event_id' = p_event_id::TEXT
        GROUP BY wl.user_id
    ) comm ON comm.user_id = pd.user_id
    WHERE pd.event_id = p_event_id AND pd.rpc_success = true;

    IF v_podium = '[]'::jsonb THEN
        SELECT COALESCE(jsonb_agg(
            jsonb_build_object(
                'user_id', top_players.user_id,
                'name', COALESCE(top_players.name, 'Usuario'),
                'avatar_id', top_players.avatar_id,
                'rank', top_players.final_placement,
                'amount', 0,
                'commission', COALESCE(top_players.total_commission, 0)
            ) ORDER BY top_players.final_placement
        ), '[]'::jsonb)
        INTO v_podium
        FROM (
            SELECT gp.user_id, gp.final_placement, pr.name, pr.avatar_id, comm.total_commission
            FROM game_players gp
            LEFT JOIN profiles pr ON pr.id = gp.user_id
            LEFT JOIN (
                SELECT wl.user_id, SUM(wl.amount)::INT AS total_commission
                FROM wallet_ledger wl
                WHERE wl.metadata->>'type' = 'runner_bet_commission'
                  AND wl.metadata->>'event_id' = p_event_id::TEXT
                GROUP BY wl.user_id
            ) comm ON comm.user_id = gp.user_id
            WHERE gp.event_id = p_event_id
              AND gp.final_placement IS NOT NULL
              AND gp.status != 'spectator'
            ORDER BY gp.final_placement
            LIMIT 3
        ) top_players;
    END IF;

    SELECT COALESCE(SUM(amount), 0) INTO v_betting_pot
    FROM bets WHERE event_id = p_event_id;

    SELECT COALESCE(jsonb_agg(bettor_data ORDER BY (bettor_data->>'total_won')::INT DESC), '[]'::jsonb)
    INTO v_bettors
    FROM (
        SELECT jsonb_build_object(
            'user_id', b_agg.user_id,
            'name', COALESCE(pr.name, 'Apostador'),
            'avatar_id', pr.avatar_id,
            'total_bet', b_agg.total_bet,
            'total_won', COALESCE(wl_agg.total_won, 0),
            'bets_count', b_agg.bets_count,
            'net', COALESCE(wl_agg.total_won, 0) - b_agg.total_bet,
            'individual_bets', b_agg.individual_bets
        ) AS bettor_data
        FROM (
            SELECT
                b.user_id,
                SUM(b.amount)::INT AS total_bet,
                COUNT(*)::INT AS bets_count,
                jsonb_agg(
                    jsonb_build_object(
                        'racer_id', b.racer_id,
                        'racer_name', COALESCE(racer_pr.name, 'Jugador'),
                        'amount', b.amount,
                        'won', (b.racer_id = v_event.winner_id)
                    )
                ) AS individual_bets
            FROM bets b
            LEFT JOIN profiles racer_pr ON racer_pr.id = b.racer_id
            WHERE b.event_id = p_event_id
            GROUP BY b.user_id
        ) b_agg
        LEFT JOIN profiles pr ON pr.id = b_agg.user_id
        LEFT JOIN (
            SELECT wl.user_id, SUM(wl.amount)::INT AS total_won
            FROM wallet_ledger wl
            WHERE wl.metadata->>'type' = 'bet_payout'
              AND wl.metadata->>'event_id' = p_event_id::TEXT
            GROUP BY wl.user_id
        ) wl_agg ON wl_agg.user_id = b_agg.user_id
    ) sub;

    RETURN jsonb_build_object(
        'success', true,
        'pot', FLOOR(COALESCE(v_event.pot, 0) * 0.70)::INT,
        'betting_pot', v_betting_pot,
        'winner_id', v_event.winner_id,
        'podium', v_podium,
        'bettors', v_bettors
    );

EXCEPTION WHEN OTHERS THEN
    RETURN jsonb_build_object('success', false, 'message', SQLERRM);
END;
$function$;

REVOKE ALL ON FUNCTION public.get_admin_event_financials(uuid) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.get_admin_event_financials(uuid) TO authenticated, service_role;

CREATE OR REPLACE FUNCTION public.is_full_admin(p_user_id uuid)
 RETURNS boolean
 LANGUAGE sql
 STABLE
 SECURITY DEFINER
 SET search_path = public
AS $function$
  SELECT EXISTS (
    SELECT 1 FROM public.profiles
    WHERE id = p_user_id AND role = 'admin'
  );
$function$;

REVOKE ALL ON FUNCTION public.is_full_admin(uuid) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.is_full_admin(uuid) TO authenticated, service_role;

CREATE OR REPLACE FUNCTION public.is_own_auth_email(p_email text)
 RETURNS boolean
 LANGUAGE sql
 STABLE
 SECURITY DEFINER
 SET search_path = public
AS $function$
  SELECT EXISTS (
    SELECT 1 FROM auth.users u
    WHERE u.id = auth.uid()
      AND lower(p_email) = lower(u.email)
  );
$function$;

REVOKE ALL ON FUNCTION public.is_own_auth_email(text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.is_own_auth_email(text) TO authenticated, service_role;

CREATE OR REPLACE FUNCTION public.platform_treasury_user_id()
 RETURNS uuid
 LANGUAGE sql
 STABLE
 SECURITY DEFINER
 SET search_path = public
AS $function$
  SELECT p.id
  FROM public.app_config c
  JOIN public.profiles p ON p.id::text = c.value #>> '{}'
  WHERE c.key = 'treasury_user_id';
$function$;

REVOKE ALL ON FUNCTION public.platform_treasury_user_id() FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.platform_treasury_user_id() TO service_role;

CREATE OR REPLACE FUNCTION public.get_platform_treasury_clovers()
 RETURNS numeric
 LANGUAGE plpgsql
 STABLE
 SECURITY DEFINER
 SET search_path = public
AS $function$
BEGIN
  IF NOT (COALESCE(auth.role(), '') = 'service_role' OR COALESCE(public.is_admin(auth.uid()), false)) THEN
    RAISE EXCEPTION 'Forbidden: Admin role required' USING ERRCODE = '42501';
  END IF;

  RETURN COALESCE(
    (SELECT clovers FROM public.profiles WHERE id = public.platform_treasury_user_id()),
    0
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.get_platform_treasury_clovers() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.get_platform_treasury_clovers() TO authenticated, service_role;

CREATE OR REPLACE FUNCTION public.protect_profile_sensitive_columns()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path = public
AS $function$
DECLARE
  v_editable constant text[] := ARRAY[
    'name', 'email', 'phone', 'dni', 'avatar_id', 'avatar_url',
    'stripe_customer_id', 'updated_at', 'email_verified'
  ];
  v_changed text;
BEGIN
  IF current_user NOT IN ('authenticated', 'anon') OR pg_trigger_depth() > 1 THEN
    RETURN NEW;
  END IF;

  IF EXISTS (
    SELECT 1 FROM public.profiles caller_profile
    WHERE caller_profile.id = auth.uid() AND caller_profile.role = 'admin'
  ) THEN
    RETURN NEW;
  END IF;

  IF TG_OP = 'INSERT' THEN
    IF NEW.email IS NOT NULL AND NOT public.is_own_auth_email(NEW.email) THEN
      RAISE EXCEPTION 'El email del perfil debe ser el de tu cuenta'
        USING ERRCODE = '42501';
    END IF;
    IF NEW.role IS DISTINCT FROM 'user'
       OR COALESCE(NEW.clovers, 0) <> 0
       OR NEW.status IN ('active', 'banned', 'suspended') THEN
      RAISE EXCEPTION 'No puedes crear un perfil con rol, saldo o estado propios'
        USING ERRCODE = '42501';
    END IF;
    RETURN NEW;
  END IF;

  IF NEW.email IS DISTINCT FROM OLD.email AND NOT public.is_own_auth_email(NEW.email) THEN
    RAISE EXCEPTION 'El email del perfil debe ser el de tu cuenta'
      USING ERRCODE = '42501';
  END IF;

  IF NEW.email_verified IS TRUE AND OLD.email_verified IS NOT TRUE THEN
    RAISE EXCEPTION 'No puedes marcar tu email como verificado'
      USING ERRCODE = '42501';
  END IF;

  SELECT string_agg(n.key, ', ' ORDER BY n.key) INTO v_changed
  FROM jsonb_each(to_jsonb(NEW)) n
  JOIN jsonb_each(to_jsonb(OLD)) o USING (key)
  WHERE n.value IS DISTINCT FROM o.value
    AND n.key <> ALL (v_editable);

  IF v_changed IS NOT NULL THEN
    RAISE EXCEPTION 'No puedes modificar estos campos de tu perfil: %', v_changed
      USING ERRCODE = '42501';
  END IF;

  RETURN NEW;
END;
$function$;

REVOKE ALL ON FUNCTION public.protect_profile_sensitive_columns() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.protect_profile_sensitive_columns() TO authenticated, service_role;

INSERT INTO public.app_config (key, value, description, updated_at)
SELECT 'treasury_user_id', to_jsonb(u.id::text), 'Cuenta de tesoreria que recibe la comision de los eventos', now()
FROM auth.users u
WHERE lower(u.email) = 'tesoreria@maphunter.com'
ORDER BY u.created_at
LIMIT 1
ON CONFLICT (key) DO NOTHING;

CREATE OR REPLACE FUNCTION public.find_auth_user_id_by_email(p_email text)
 RETURNS uuid
 LANGUAGE sql
 STABLE
 SECURITY DEFINER
 SET search_path = public
AS $function$
  SELECT u.id
  FROM auth.users u
  WHERE lower(u.email) = lower(trim(p_email))
  LIMIT 1;
$function$;

REVOKE ALL ON FUNCTION public.find_auth_user_id_by_email(text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.find_auth_user_id_by_email(text) TO service_role;

DROP POLICY IF EXISTS "Admin Write" ON public.app_config;

CREATE OR REPLACE FUNCTION public.update_auto_event_settings(p_settings jsonb)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path = public
AS $function$
DECLARE
  v_is_service_role boolean := COALESCE(auth.jwt() ->> 'role', '') = 'service_role';
  v_current_settings jsonb;
  v_fee_key text;
BEGIN
  IF NOT (
    v_is_service_role OR
    EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role IN ('admin', 'user_staff'))
  ) THEN
    RAISE EXCEPTION 'Solo administradores pueden cambiar la configuración'
      USING ERRCODE = '42501';
  END IF;

  IF NOT (v_is_service_role OR public.is_full_admin(auth.uid())) THEN
    SELECT value INTO v_current_settings
    FROM public.app_config
    WHERE key = 'online_automation_config';

    FOREACH v_fee_key IN ARRAY ARRAY['min_fee', 'max_fee', 'fee_step'] LOOP
      IF p_settings -> v_fee_key IS DISTINCT FROM v_current_settings -> v_fee_key THEN
        RAISE EXCEPTION 'Solo un administrador puede cambiar las cuotas de los eventos automaticos'
          USING ERRCODE = '42501';
      END IF;
    END LOOP;
  END IF;

  INSERT INTO public.app_config (key, value, updated_at, updated_by)
  VALUES ('online_automation_config', p_settings, now(), auth.uid())
  ON CONFLICT (key) DO UPDATE
  SET value = EXCLUDED.value, updated_at = now(), updated_by = EXCLUDED.updated_by;
END;
$function$;

REVOKE ALL ON FUNCTION public.update_auto_event_settings(jsonb) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.update_auto_event_settings(jsonb) TO authenticated, service_role;

DROP POLICY IF EXISTS withdrawal_requests_admin_update ON public.withdrawal_requests;
DROP POLICY IF EXISTS withdrawal_requests_admin_select ON public.withdrawal_requests;
CREATE POLICY withdrawal_requests_admin_select
  ON public.withdrawal_requests
  FOR SELECT
  TO authenticated
  USING (public.is_full_admin(auth.uid()));

DROP POLICY IF EXISTS "Solo admins pueden actualizar game_players" ON public.game_players;
CREATE POLICY "Solo admins pueden actualizar game_players"
  ON public.game_players
  FOR UPDATE
  TO authenticated
  USING (public.is_full_admin(auth.uid()))
  WITH CHECK (public.is_full_admin(auth.uid()));

CREATE OR REPLACE FUNCTION public.admin_complete_clue(p_clue_id bigint, p_answer text DEFAULT ''::text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path = public
AS $function$
BEGIN
  IF NOT COALESCE(public.is_full_admin(auth.uid()), false) THEN
    RETURN jsonb_build_object('success', false, 'error', 'Forbidden: admin only');
  END IF;

  RETURN public.submit_clue_answer(p_clue_id, p_answer);
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_complete_clue(bigint, text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_complete_clue(bigint, text) TO authenticated, service_role;

CREATE OR REPLACE FUNCTION public.admin_skip_clue(p_clue_id bigint, p_user_id uuid DEFAULT NULL::uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path = public
AS $function$
DECLARE
  v_user_id uuid;
BEGIN
  v_user_id := public.resolve_acting_user_id(p_user_id);
  IF v_user_id IS NULL OR NOT public.is_full_admin(v_user_id) THEN
    RETURN jsonb_build_object('success', false, 'error', 'Forbidden: admin only');
  END IF;

  PERFORM public.set_transaction_auth_uid(v_user_id);
  RETURN public.skip_clue_rpc(p_clue_id);
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_skip_clue(bigint, uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_skip_clue(bigint, uuid) TO service_role;

DROP FUNCTION IF EXISTS public.cleanup_expired_powers();

UPDATE public.profiles p
SET email = u.email
FROM auth.users u
WHERE p.id = u.id
  AND p.email IS DISTINCT FROM u.email;

CREATE OR REPLACE FUNCTION public.handle_user_email_update()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path = public
AS $function$
BEGIN
  IF (OLD.email IS DISTINCT FROM NEW.email) OR
     (OLD.email_change IS DISTINCT FROM NEW.email_change AND (NEW.email_change IS NULL OR NEW.email_change = '')) THEN
    UPDATE public.profiles
    SET
      email_verified = true,
      email = NEW.email
    WHERE id = NEW.id;
  END IF;

  RETURN NEW;
END;
$function$;

REVOKE ALL ON FUNCTION public.handle_user_email_update() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.handle_user_email_update() TO authenticated, service_role;

CREATE OR REPLACE FUNCTION public.handle_status_on_power_expiry()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path = public
AS $function$
BEGIN
  IF OLD.power_slug = 'invisibility' THEN
    UPDATE public.profiles
    SET status = 'active'
    WHERE id = (SELECT user_id FROM public.game_players WHERE id = OLD.target_id)
      AND status IS DISTINCT FROM 'banned'
      AND status IS DISTINCT FROM 'suspended';
  END IF;
  RETURN OLD;
END;
$function$;

REVOKE ALL ON FUNCTION public.handle_status_on_power_expiry() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.handle_status_on_power_expiry() TO authenticated, service_role;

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
  IF NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_full_admin(auth.uid())) THEN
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

REVOKE ALL ON FUNCTION public.mark_withdrawal_completed(uuid, jsonb) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.mark_withdrawal_completed(uuid, jsonb) TO authenticated, service_role;

CREATE OR REPLACE FUNCTION public.mark_withdrawal_failed(p_request_id uuid, p_provider_data jsonb, p_refund boolean DEFAULT true)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
  v_req record;
BEGIN
  IF NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_full_admin(auth.uid())) THEN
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

REVOKE ALL ON FUNCTION public.mark_withdrawal_failed(uuid, jsonb, boolean) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.mark_withdrawal_failed(uuid, jsonb, boolean) TO authenticated, service_role;

CREATE OR REPLACE FUNCTION public.get_withdrawal_requests_with_profiles(p_status text DEFAULT 'all'::text)
 RETURNS TABLE(id uuid, user_id uuid, plan_id uuid, payment_method_id uuid, gateway text, clovers_cost integer, amount_usd numeric, amount_ves numeric, bcv_rate numeric, status text, provider_data jsonb, created_at timestamp with time zone, name text, email text)
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
BEGIN
    IF NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_full_admin(auth.uid())) THEN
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

REVOKE ALL ON FUNCTION public.get_withdrawal_requests_with_profiles(text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.get_withdrawal_requests_with_profiles(text) TO authenticated, service_role;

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
  IF NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_full_admin(auth.uid())) THEN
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

REVOKE ALL ON FUNCTION public.safe_reset_event(uuid, uuid) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.safe_reset_event(uuid, uuid) TO authenticated, service_role;

CREATE OR REPLACE FUNCTION public.admin_gift_power(p_user_id uuid, p_event_id uuid, p_power_slug text, p_quantity integer DEFAULT 1)
 RETURNS integer
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
  v_game_player_id uuid;
  v_power_id uuid;
  v_new_quantity integer;
BEGIN
  IF NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_full_admin(auth.uid())) THEN
    RAISE EXCEPTION 'Only an administrator can gift powers'
      USING ERRCODE = '42501';
  END IF;

  IF p_quantity IS NULL OR p_quantity <= 0 THEN
    RAISE EXCEPTION 'Quantity must be positive'
      USING ERRCODE = '22023';
  END IF;

  SELECT id INTO v_game_player_id
  FROM public.game_players
  WHERE user_id = p_user_id AND event_id = p_event_id
  FOR UPDATE;

  IF v_game_player_id IS NULL THEN
    RAISE EXCEPTION 'Player not found in this event'
      USING ERRCODE = 'P0002';
  END IF;

  SELECT id INTO v_power_id
  FROM public.powers
  WHERE slug = p_power_slug
  LIMIT 1;

  IF v_power_id IS NULL THEN
    RAISE EXCEPTION 'Power not found: %', p_power_slug
      USING ERRCODE = '22023';
  END IF;

  INSERT INTO public.player_powers (game_player_id, power_id, quantity)
  VALUES (v_game_player_id, v_power_id, p_quantity)
  ON CONFLICT (game_player_id, power_id)
  DO UPDATE SET quantity = public.player_powers.quantity + EXCLUDED.quantity
  RETURNING quantity INTO v_new_quantity;

  RETURN v_new_quantity;
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_gift_power(uuid, uuid, text, integer) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_gift_power(uuid, uuid, text, integer) TO authenticated, service_role;

CREATE OR REPLACE FUNCTION public.admin_credit_clovers(p_user_id uuid, p_amount integer, p_reason text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
BEGIN
  IF NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_full_admin(auth.uid())) THEN
    RAISE EXCEPTION 'Admin only' USING ERRCODE = '42501';
  END IF;
  UPDATE profiles SET clovers = COALESCE(clovers,0) + p_amount WHERE id = p_user_id;
  INSERT INTO wallet_ledger (user_id, amount, description, metadata)
  VALUES (p_user_id, p_amount, p_reason,
    jsonb_build_object('type','admin_credit','admin_id',auth.uid()::text));
END; $function$;

REVOKE ALL ON FUNCTION public.admin_credit_clovers(uuid, integer, text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_credit_clovers(uuid, integer, text) TO authenticated, service_role;

CREATE OR REPLACE FUNCTION public.admin_set_game_player_stat(p_user_id uuid, p_event_id uuid, p_stat text, p_value integer)
 RETURNS integer
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
  v_game_player_id uuid;
  v_new_value integer;
BEGIN
  IF NOT (
    COALESCE(auth.role(), '') = 'service_role'
    OR (p_stat = 'coins' AND public.is_full_admin(auth.uid()))
    OR (p_stat IS DISTINCT FROM 'coins' AND public.is_admin(auth.uid()))
  ) THEN
    RAISE EXCEPTION 'Only an administrator can change player stats'
      USING ERRCODE = '42501';
  END IF;

  IF p_stat IS NULL OR p_stat NOT IN ('coins', 'lives') THEN
    RAISE EXCEPTION 'Stat must be coins or lives'
      USING ERRCODE = '22023';
  END IF;

  SELECT id INTO v_game_player_id
  FROM public.game_players
  WHERE user_id = p_user_id AND event_id = p_event_id
  FOR UPDATE;

  IF v_game_player_id IS NULL THEN
    RAISE EXCEPTION 'Player not found in this event'
      USING ERRCODE = 'P0002';
  END IF;

  v_new_value := GREATEST(COALESCE(p_value, 0), 0);

  IF p_stat = 'lives' THEN
    v_new_value := LEAST(v_new_value, 3);
    UPDATE public.game_players SET lives = v_new_value, updated_at = now() WHERE id = v_game_player_id;
  ELSE
    UPDATE public.game_players SET coins = v_new_value, updated_at = now() WHERE id = v_game_player_id;
  END IF;

  RETURN v_new_value;
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_set_game_player_stat(uuid, uuid, text, integer) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_set_game_player_stat(uuid, uuid, text, integer) TO authenticated, service_role;

CREATE OR REPLACE FUNCTION public.admin_adjust_game_player_stat(p_user_id uuid, p_event_id uuid, p_stat text, p_delta integer)
 RETURNS integer
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
  v_game_player_id uuid;
  v_current_coins bigint;
  v_current_lives integer;
  v_new_value bigint;
BEGIN
  IF NOT (
    COALESCE(auth.role(), '') = 'service_role'
    OR (p_stat = 'coins' AND public.is_full_admin(auth.uid()))
    OR (p_stat IS DISTINCT FROM 'coins' AND public.is_admin(auth.uid()))
  ) THEN
    RAISE EXCEPTION 'Only an administrator can change player stats'
      USING ERRCODE = '42501';
  END IF;

  IF p_stat IS NULL OR p_stat NOT IN ('coins', 'lives') THEN
    RAISE EXCEPTION 'Stat must be coins or lives'
      USING ERRCODE = '22023';
  END IF;

  SELECT id, coins, lives INTO v_game_player_id, v_current_coins, v_current_lives
  FROM public.game_players
  WHERE user_id = p_user_id AND event_id = p_event_id
  FOR UPDATE;

  IF v_game_player_id IS NULL THEN
    RAISE EXCEPTION 'Player not found in this event'
      USING ERRCODE = 'P0002';
  END IF;

  IF p_stat = 'lives' THEN
    v_new_value := LEAST(GREATEST(COALESCE(v_current_lives, 0) + COALESCE(p_delta, 0), 0), 3);
    UPDATE public.game_players SET lives = v_new_value, updated_at = now() WHERE id = v_game_player_id;
  ELSE
    v_new_value := GREATEST(COALESCE(v_current_coins, 0) + COALESCE(p_delta, 0), 0);
    UPDATE public.game_players SET coins = v_new_value, updated_at = now() WHERE id = v_game_player_id;
  END IF;

  RETURN v_new_value;
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_adjust_game_player_stat(uuid, uuid, text, integer) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_adjust_game_player_stat(uuid, uuid, text, integer) TO authenticated, service_role;

CREATE OR REPLACE FUNCTION public.distribute_event_prizes(p_event_id uuid)
 RETURNS json
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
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
    OR COALESCE(public.is_full_admin(auth.uid()), false);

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
    v_treasury_user_id := public.platform_treasury_user_id();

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

REVOKE ALL ON FUNCTION public.distribute_event_prizes(uuid) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.distribute_event_prizes(uuid) TO authenticated, service_role;

CREATE OR REPLACE FUNCTION public.protect_event_pot()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path = public
AS $function$
BEGIN
  IF current_user NOT IN ('authenticated', 'anon') OR pg_trigger_depth() > 1 THEN
    RETURN NEW;
  END IF;

  IF TG_OP = 'INSERT' THEN
    IF COALESCE(NEW.pot, 0) = 0 THEN
      RETURN NEW;
    END IF;
  ELSIF NEW.pot IS NOT DISTINCT FROM OLD.pot THEN
    RETURN NEW;
  END IF;

  IF EXISTS (
    SELECT 1 FROM public.profiles caller_profile
    WHERE caller_profile.id = auth.uid() AND caller_profile.role = 'admin'
  ) THEN
    RETURN NEW;
  END IF;

  RAISE EXCEPTION 'Solo un administrador puede cambiar el bote del evento'
    USING ERRCODE = '42501';
END;
$function$;

REVOKE ALL ON FUNCTION public.protect_event_pot() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.protect_event_pot() TO authenticated, service_role;

DROP TRIGGER IF EXISTS protect_event_pot ON public.events;
CREATE TRIGGER protect_event_pot
  BEFORE INSERT OR UPDATE ON public.events
  FOR EACH ROW EXECUTE FUNCTION public.protect_event_pot();

DROP FUNCTION IF EXISTS public.get_game_leaderboard(uuid);
DROP FUNCTION IF EXISTS public.toggle_event_member_ban(uuid, uuid, text);
DROP FUNCTION IF EXISTS public.update_game_progress(uuid, uuid, integer);
