-- =============================================================================
-- Sincroniza el repo con producción (hyjelngckvqoanckqwep), que es el esquema de
-- referencia. Todo lo de este archivo YA EXISTE en prod: se hizo a mano (SQL
-- editor) y no tenía migración. En prod no cambia nada; en una base nueva
-- (local) o atrasada (dev) deja el mismo esquema que prod.
--
-- Fuente: catálogo de prod leído el 2026-11-30 (pg_get_functiondef,
-- pg_get_triggerdef, proacl, storage.buckets, cron.job).
--
-- NO incluye, a propósito:
--   * cron "automate-online-events": en prod lleva un JWT escrito en el comando.
--     El equivalente seguro es "auto-online-event-tick" (lee la URL/clave del vault).
--   * cron "bcv-daily-rate-update": en prod tiene <PROJECT_REF>/<SERVICE_ROLE_KEY>
--     sin reemplazar (falla a diario) y duplica "update-bcv-rate-job".
-- =============================================================================

-- 1. buy_item (6 args): versión de prod. store_prices manda para todos los roles;
--    spectator_config queda como respaldo para espectadores. (Las migraciones
--    anteriores dejaban otra lógica con mall_stores.)
CREATE OR REPLACE FUNCTION public.buy_item(p_user_id uuid, p_event_id uuid, p_item_id text, p_cost integer, p_is_power boolean DEFAULT true, p_game_player_id uuid DEFAULT NULL::uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
    v_game_player_id UUID;
    v_current_coins BIGINT;
    v_current_clovers BIGINT;
    v_new_balance BIGINT;
    v_power_id UUID;
    v_current_qty INT;
    v_player_status TEXT;
    v_spectator_config JSONB;
    v_store_prices JSONB;
    v_final_cost INT;
    v_is_spectator BOOLEAN := FALSE;
BEGIN
    -- 1. Resolve Game Player ID & Status
    IF p_game_player_id IS NOT NULL THEN
        SELECT id, status INTO v_game_player_id, v_player_status
        FROM public.game_players
        WHERE id = p_game_player_id;
    ELSE
        SELECT id, status INTO v_game_player_id, v_player_status
        FROM public.game_players
        WHERE user_id = p_user_id AND event_id = p_event_id
        LIMIT 1;
    END IF;

    IF v_game_player_id IS NULL THEN
        RAISE EXCEPTION 'Player not found in this event';
    END IF;

    -- Determine if Spectator
    IF v_player_status = 'spectator' THEN
        v_is_spectator := TRUE;
    END IF;

    -- 2. DETERMINE COST
    v_final_cost := p_cost;
    
    -- Fetch event-specific pricing
    SELECT store_prices, spectator_config INTO v_store_prices, v_spectator_config
    FROM public.events
    WHERE id = p_event_id;
    
    -- PRIORITY 1: store_prices (Global Event Prices for all roles)
    IF v_store_prices IS NOT NULL AND (v_store_prices->>p_item_id) IS NOT NULL THEN
        v_final_cost := (v_store_prices->>p_item_id)::INT;
    -- PRIORITY 2: spectator_config (Legacy/Specific for Spectators)
    ELSIF v_is_spectator AND v_spectator_config IS NOT NULL AND (v_spectator_config->>p_item_id) IS NOT NULL THEN
        v_final_cost := (v_spectator_config->>p_item_id)::INT;
    END IF;

    -- 3. Check Funds
    IF v_is_spectator THEN
        -- SPECTATORS: Pay with CLOVERS from PROFILES
        SELECT clovers INTO v_current_clovers
        FROM public.profiles
        WHERE id = p_user_id;

        IF v_current_clovers IS NULL THEN v_current_clovers := 0; END IF;

        IF v_current_clovers < v_final_cost THEN
            RAISE EXCEPTION 'Insufficient clovers. Required: %, Available: %', v_final_cost, v_current_clovers;
        END IF;
    ELSE
        -- PLAYERS: Pay with COINS from GAME_PLAYERS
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

    -- 4. Inventory Logic
    IF p_item_id = 'extra_life' THEN
         UPDATE public.game_players
         SET lives = LEAST(lives + 1, 3)
         WHERE id = v_game_player_id;
         
    ELSIF p_is_power THEN
        -- Find Power ID by slug
        SELECT id INTO v_power_id FROM public.powers WHERE slug = p_item_id LIMIT 1;
        
        IF v_power_id IS NULL THEN
            RAISE EXCEPTION 'Power not found: %', p_item_id;
        END IF;

        -- Upsert logic for player_powers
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

    -- 5. Deduct Method (Split by Role)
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

    -- 6. Record Transaction
    INSERT INTO public.transactions (id, game_player_id, transaction_type, coins_change, description)
    VALUES (gen_random_uuid(), v_game_player_id, 'purchase', -v_final_cost, 'Purchase ' || p_item_id || (CASE WHEN v_is_spectator THEN ' (Spec)' ELSE '' END));

    RETURN jsonb_build_object('success', true, 'new_balance', v_new_balance, 'cost_deducted', v_final_cost);
END;
$function$;

-- 2. Funciones que solo existían en prod
CREATE OR REPLACE FUNCTION public.get_withdrawal_requests_with_profiles(p_status text DEFAULT 'all'::text)
 RETURNS TABLE(id uuid, user_id uuid, plan_id uuid, payment_method_id uuid, gateway text, clovers_cost integer, amount_usd numeric, amount_ves numeric, bcv_rate numeric, status text, provider_data jsonb, created_at timestamp with time zone, name text, email text)
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
BEGIN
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

CREATE OR REPLACE FUNCTION public.notify_active_power_broadcast()
 RETURNS trigger
 LANGUAGE plpgsql
AS $function$
BEGIN
  -- Esta función suele enviar una notificación para que Supabase Realtime
  -- la capture y la envíe a tu app de React/Flutter.
  PERFORM pg_notify('pgrst', json_build_object('table', 'active_powers', 'record', row_to_json(NEW))::text);
  RETURN NEW;
END;
$function$;

CREATE OR REPLACE FUNCTION public.notify_combat_event_broadcast()
 RETURNS trigger
 LANGUAGE plpgsql
AS $function$
BEGIN
  PERFORM pg_notify('pgrst', json_build_object('table', 'combat_events', 'record', row_to_json(NEW))::text);
  RETURN NEW;
END;
$function$;

-- 3. Triggers de broadcast (realtime) que solo existían en prod
DROP TRIGGER IF EXISTS trg_active_power_broadcast ON public.active_powers;
CREATE TRIGGER trg_active_power_broadcast AFTER INSERT ON public.active_powers
  FOR EACH ROW EXECUTE FUNCTION public.notify_active_power_broadcast();

DROP TRIGGER IF EXISTS trg_combat_event_broadcast ON public.combat_events;
CREATE TRIGGER trg_combat_event_broadcast AFTER INSERT ON public.combat_events
  FOR EACH ROW EXECUTE FUNCTION public.notify_combat_event_broadcast();

-- 4. Permisos: en prod resolve_event_bets no la pueden ejecutar anon/authenticated
REVOKE EXECUTE ON FUNCTION public.resolve_event_bets(uuid, uuid) FROM anon, authenticated;

-- 5. Buckets de storage (en prod: públicos, sin límite de tamaño ni MIME)
INSERT INTO storage.buckets (id, name, public)
VALUES
  ('branding', 'branding', true),
  ('documents', 'documents', true),
  ('events-images', 'events-images', true),
  ('sponsor-assets', 'sponsor-assets', true)
ON CONFLICT (id) DO NOTHING;

-- 6. Crons que solo existían en prod (cron.schedule con el mismo nombre actualiza el job)
SELECT cron.schedule('cleanup-defenses', '* * * * *', 'SELECT public.cleanup_expired_defenses();');
SELECT cron.schedule('update-bcv-rate-job', '0 4 * * *', 'SELECT public.trigger_bcv_update();');
