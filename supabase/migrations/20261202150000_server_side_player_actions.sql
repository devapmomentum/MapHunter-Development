CREATE OR REPLACE VIEW public.profiles_public AS
SELECT
  id,
  name,
  avatar_id,
  level,
  total_xp,
  profession,
  won_events_count,
  avatar_url
FROM public.profiles;

ALTER VIEW public.profiles_public SET (security_invoker = false);

REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON public.profiles_public FROM PUBLIC, anon, authenticated;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON public.active_events_view FROM PUBLIC, anon, authenticated;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON public.event_pools FROM PUBLIC, anon, authenticated;
REVOKE ALL ON public.profiles_public FROM PUBLIC, anon;
GRANT SELECT ON public.profiles_public TO authenticated, service_role;

CREATE OR REPLACE FUNCTION public.get_event_leaderboard(target_event_id uuid)
 RETURNS TABLE(id uuid, name text, avatar_url text, level integer, profession text, total_xp integer, completed_clues_count integer, last_completion_time timestamp with time zone, user_id uuid, game_player_id uuid, coins bigint, lives integer)
 LANGUAGE plpgsql
 SET search_path TO 'public'
AS $function$
BEGIN
  RETURN QUERY
  SELECT
    p.id,
    COALESCE(p.name, 'Jugador')::text,
    COALESCE(p.avatar_url, '')::text,
    p.level,
    p.profession::text,
    p.total_xp,
    gp.completed_clues_count,
    gp.last_active,
    p.id AS user_id,
    gp.id AS game_player_id,
    gp.coins,
    gp.lives
  FROM public.game_players gp
  JOIN public.profiles_public p ON gp.user_id = p.id
  WHERE gp.event_id = target_event_id
  ORDER BY gp.completed_clues_count DESC, gp.last_active ASC NULLS LAST;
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
    IF auth.uid() IS NULL OR auth.uid() IS DISTINCT FROM target_user_id THEN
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
           AND status IS DISTINCT FROM 'spectator'
       ) THEN
      RAISE EXCEPTION 'You are not approved for this event'
        USING ERRCODE = '42501';
    END IF;

    INSERT INTO public.game_players (user_id, event_id, lives, joined_at)
    VALUES (target_user_id, target_event_id, 3, now())
    ON CONFLICT (user_id, event_id) DO NOTHING;
  ELSE
    INSERT INTO public.game_players (user_id, event_id, lives, joined_at)
    VALUES (target_user_id, target_event_id, 3, now())
    ON CONFLICT (user_id, event_id) DO UPDATE SET lives = 3;
  END IF;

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

CREATE OR REPLACE FUNCTION public.reset_lives(p_user_id uuid)
 RETURNS integer
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
  v_game_player_id uuid;
BEGIN
  IF NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_admin(auth.uid())) THEN
    RAISE EXCEPTION 'Only an administrator can restore lives'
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
  IF NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_admin(auth.uid())) THEN
    RAISE EXCEPTION 'Only an administrator can restore lives'
      USING ERRCODE = '42501';
  END IF;

  UPDATE public.game_players
  SET lives = 3
  WHERE user_id = p_user_id AND event_id = p_event_id;

  RETURN 3;
END;
$function$;

CREATE OR REPLACE FUNCTION public.ensure_spectator_game_player(p_user_id uuid, p_event_id uuid)
 RETURNS uuid
 LANGUAGE plpgsql
 SET search_path TO 'public'
AS $function$
DECLARE
  v_game_player_id uuid;
  v_status text;
BEGIN
  IF NOT EXISTS (SELECT 1 FROM public.events WHERE id = p_event_id) THEN
    RAISE EXCEPTION 'Event not found'
      USING ERRCODE = 'P0002';
  END IF;

  INSERT INTO public.game_players (user_id, event_id, status, lives)
  VALUES (p_user_id, p_event_id, 'spectator', 0)
  ON CONFLICT (event_id, user_id) DO NOTHING;

  SELECT id, status INTO v_game_player_id, v_status
  FROM public.game_players
  WHERE user_id = p_user_id AND event_id = p_event_id
  FOR UPDATE;

  IF v_status IN ('pending', 'rejected') THEN
    UPDATE public.game_players
    SET status = 'spectator', lives = 0
    WHERE id = v_game_player_id;
  END IF;

  RETURN v_game_player_id;
END;
$function$;

CREATE OR REPLACE FUNCTION public.join_event_as_spectator(p_event_id uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
  v_user_id uuid := auth.uid();
  v_game_player_id uuid;
  v_status text;
BEGIN
  IF v_user_id IS NULL THEN
    RAISE EXCEPTION 'Authentication required'
      USING ERRCODE = '42501';
  END IF;

  v_game_player_id := public.ensure_spectator_game_player(v_user_id, p_event_id);

  SELECT status INTO v_status
  FROM public.game_players
  WHERE id = v_game_player_id;

  RETURN jsonb_build_object(
    'success', true,
    'game_player_id', v_game_player_id,
    'status', v_status
  );
END;
$function$;

CREATE OR REPLACE FUNCTION public.buy_power_as_spectator(p_event_id uuid, p_power_slug text, p_requested_cost integer)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
  v_user_id uuid := auth.uid();
  v_game_player_id uuid;
  v_status text;
BEGIN
  IF v_user_id IS NULL THEN
    RAISE EXCEPTION 'Authentication required'
      USING ERRCODE = '42501';
  END IF;

  IF p_power_slug IS NULL
     OR p_power_slug = 'extra_life'
     OR NOT EXISTS (SELECT 1 FROM public.powers WHERE slug = p_power_slug) THEN
    RAISE EXCEPTION 'Power not found: %', p_power_slug
      USING ERRCODE = '22023';
  END IF;

  v_game_player_id := public.ensure_spectator_game_player(v_user_id, p_event_id);

  SELECT status INTO v_status
  FROM public.game_players
  WHERE id = v_game_player_id
  FOR UPDATE;

  IF v_status IS DISTINCT FROM 'spectator' THEN
    RAISE EXCEPTION 'Only spectators can buy powers with clovers'
      USING ERRCODE = '42501';
  END IF;

  RETURN public.buy_item(v_user_id, p_event_id, p_power_slug, p_requested_cost, true, v_game_player_id);
END;
$function$;

CREATE OR REPLACE FUNCTION public.submit_game_request(p_event_id uuid)
 RETURNS text
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
  v_user_id uuid := auth.uid();
  v_max_participants integer;
  v_participant_count integer;
  v_request_id uuid;
BEGIN
  IF v_user_id IS NULL THEN
    RAISE EXCEPTION 'Authentication required'
      USING ERRCODE = '42501';
  END IF;

  SELECT max_participants INTO v_max_participants
  FROM public.events
  WHERE id = p_event_id;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Event not found'
      USING ERRCODE = 'P0002';
  END IF;

  IF EXISTS (
    SELECT 1 FROM public.game_players
    WHERE user_id = v_user_id
      AND event_id = p_event_id
      AND status IS DISTINCT FROM 'spectator'
  ) THEN
    RETURN 'already_player';
  END IF;

  IF EXISTS (
    SELECT 1 FROM public.game_requests
    WHERE user_id = v_user_id AND event_id = p_event_id
  ) THEN
    RETURN 'already_requested';
  END IF;

  IF COALESCE(v_max_participants, 0) > 0 THEN
    SELECT count(*) INTO v_participant_count
    FROM public.game_players
    WHERE event_id = p_event_id
      AND status IS DISTINCT FROM 'spectator';

    IF v_participant_count >= v_max_participants THEN
      RETURN 'event_full';
    END IF;
  END IF;

  INSERT INTO public.game_requests (user_id, event_id, status)
  VALUES (v_user_id, p_event_id, 'pending')
  ON CONFLICT (user_id, event_id) DO NOTHING
  RETURNING id INTO v_request_id;

  IF v_request_id IS NULL THEN
    RETURN 'already_requested';
  END IF;

  RETURN 'submitted';
END;
$function$;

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
  IF NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_admin(auth.uid())) THEN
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
  IF NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_admin(auth.uid())) THEN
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
  IF NOT (COALESCE(auth.role(), '') = 'service_role' OR public.is_admin(auth.uid())) THEN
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

CREATE OR REPLACE FUNCTION public.admin_force_apply_power(p_event_id uuid, p_target_userid uuid, p_power_slug text)
 RETURNS json
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
  v_admin_user_id uuid := auth.uid();
  v_admin_game_player_id uuid;
  v_target_game_player_id uuid;
  v_power_id uuid;
  v_power_duration integer;
BEGIN
  IF v_admin_user_id IS NULL OR NOT public.is_admin(v_admin_user_id) THEN
    RAISE EXCEPTION 'Only an administrator can force powers'
      USING ERRCODE = '42501';
  END IF;

  SELECT id INTO v_target_game_player_id
  FROM public.game_players
  WHERE event_id = p_event_id AND user_id = p_target_userid
  FOR UPDATE;

  IF v_target_game_player_id IS NULL THEN
    RETURN json_build_object('success', false, 'error', 'target_not_in_event');
  END IF;

  SELECT id, duration INTO v_power_id, v_power_duration
  FROM public.powers
  WHERE slug = p_power_slug;

  IF v_power_id IS NULL THEN
    RETURN json_build_object('success', false, 'error', 'power_not_found');
  END IF;

  INSERT INTO public.game_players (event_id, user_id, status, lives)
  VALUES (p_event_id, v_admin_user_id, 'spectator', 0)
  ON CONFLICT (event_id, user_id) DO NOTHING;

  SELECT id INTO v_admin_game_player_id
  FROM public.game_players
  WHERE event_id = p_event_id AND user_id = v_admin_user_id;

  IF p_power_slug = 'life_steal' THEN
    UPDATE public.game_players
    SET lives = GREATEST(lives - 1, 0), updated_at = now()
    WHERE id = v_target_game_player_id;
  END IF;

  INSERT INTO public.active_powers (event_id, caster_id, target_id, power_id, power_slug, expires_at)
  VALUES (
    p_event_id,
    v_admin_game_player_id,
    v_target_game_player_id,
    v_power_id,
    p_power_slug,
    now() + make_interval(secs => COALESCE(v_power_duration, 20))
  );

  INSERT INTO public.combat_events (event_id, attacker_id, target_id, power_id, power_slug, result_type)
  VALUES (p_event_id, v_admin_game_player_id, v_target_game_player_id, v_power_id, p_power_slug, 'admin_force');

  RETURN json_build_object('success', true);
END;
$function$;

REVOKE ALL ON FUNCTION public.ensure_spectator_game_player(uuid, uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.ensure_spectator_game_player(uuid, uuid) TO service_role;

REVOKE ALL ON FUNCTION public.use_life_steal_atomic(uuid, uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.execute_combat_power(uuid, uuid, uuid, uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.broadcast_power(uuid, text, jsonb, uuid, integer) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.join_game(uuid, uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.use_life_steal_atomic(uuid, uuid) TO service_role;
GRANT EXECUTE ON FUNCTION public.execute_combat_power(uuid, uuid, uuid, uuid) TO service_role;
GRANT EXECUTE ON FUNCTION public.broadcast_power(uuid, text, jsonb, uuid, integer) TO service_role;
GRANT EXECUTE ON FUNCTION public.join_game(uuid, uuid) TO service_role;

REVOKE ALL ON FUNCTION public.initialize_game_for_user(uuid, uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.reset_lives(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.reset_lives(uuid, uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.join_event_as_spectator(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.buy_power_as_spectator(uuid, text, integer) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.submit_game_request(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.admin_set_game_player_stat(uuid, uuid, text, integer) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.admin_adjust_game_player_stat(uuid, uuid, text, integer) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.admin_gift_power(uuid, uuid, text, integer) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.admin_force_apply_power(uuid, uuid, text) FROM PUBLIC, anon;

GRANT EXECUTE ON FUNCTION public.initialize_game_for_user(uuid, uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.reset_lives(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.reset_lives(uuid, uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.join_event_as_spectator(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.buy_power_as_spectator(uuid, text, integer) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.submit_game_request(uuid) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.admin_set_game_player_stat(uuid, uuid, text, integer) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.admin_adjust_game_player_stat(uuid, uuid, text, integer) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.admin_gift_power(uuid, uuid, text, integer) TO authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.admin_force_apply_power(uuid, uuid, text) TO authenticated, service_role;
