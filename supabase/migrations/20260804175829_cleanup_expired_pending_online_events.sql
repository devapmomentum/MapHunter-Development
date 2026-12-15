CREATE OR REPLACE FUNCTION public.cleanup_expired_pending_online_events()
RETURNS integer
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_event RECORD;
  v_config JSONB;
  v_min_players INT;
  v_player_count INT;
  v_configured_winners INT;
  v_resolved_count INT := 0;
BEGIN
  SELECT value INTO v_config
  FROM public.app_config
  WHERE key = 'online_automation_config';

  v_min_players := COALESCE((v_config->>'min_players_to_start')::int, 5);

  FOR v_event IN
    SELECT id
    FROM public.events
    WHERE is_automated = true
      AND type = 'online'
      AND status = 'pending'
      AND date < (NOW() AT TIME ZONE 'UTC')
  LOOP
    SELECT COUNT(*) INTO v_player_count
    FROM public.game_players
    WHERE event_id = v_event.id
      AND status NOT IN ('spectator', 'banned');

    IF v_player_count >= v_min_players THEN
      v_configured_winners := CASE
        WHEN v_player_count < 6  THEN 1
        WHEN v_player_count < 11 THEN 2
        ELSE 3
      END;

      UPDATE public.events
      SET status = 'active',
          configured_winners = v_configured_winners
      WHERE id = v_event.id
        AND status = 'pending';
    ELSE
      DELETE FROM public.events
      WHERE id = v_event.id
        AND status = 'pending';
    END IF;

    v_resolved_count := v_resolved_count + 1;
  END LOOP;

  RETURN v_resolved_count;
END;
$$;

GRANT EXECUTE ON FUNCTION public.cleanup_expired_pending_online_events() TO service_role;

DO $$
BEGIN
  PERFORM cron.unschedule('cleanup-expired-pending-online-events');
EXCEPTION WHEN OTHERS THEN
  NULL;
END $$;

SELECT cron.schedule(
  'cleanup-expired-pending-online-events',
  '*/2 * * * *',
  $$ SELECT public.cleanup_expired_pending_online_events(); $$
);
