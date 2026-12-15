DROP POLICY IF EXISTS "Allow authenticated users to insert game_players" ON public.game_players;
DROP POLICY IF EXISTS "Players can add powers" ON public.player_powers;
DROP POLICY IF EXISTS "Enable update for own powers" ON public.player_powers;
DROP POLICY IF EXISTS "Players can activate powers" ON public.active_powers;
DROP POLICY IF EXISTS "Users can place their own bets" ON public.bets;
DROP POLICY IF EXISTS "Users can create own requests" ON public.game_requests;
DROP POLICY IF EXISTS "Players can create own transactions" ON public.transactions;
DROP POLICY IF EXISTS "Users can create their own redemptions" ON public.merchandise_redemptions;

DROP POLICY IF EXISTS "Users read own profile or public info" ON public.profiles;
DROP POLICY IF EXISTS "profiles_select_own_or_admin" ON public.profiles;

CREATE POLICY "profiles_select_own_or_admin"
  ON public.profiles
  FOR SELECT
  TO authenticated
  USING (auth.uid() = id OR public.is_admin(auth.uid()));

DO $close_direct_client_writes$
DECLARE
  v_unexpected_policies text;
BEGIN
  SELECT string_agg(format('%s.%s (%s)', tablename, policyname, cmd), ', ' ORDER BY tablename, policyname)
  INTO v_unexpected_policies
  FROM pg_policies
  WHERE schemaname = 'public'
    AND permissive = 'PERMISSIVE'
    AND (
      (
        tablename IN ('game_players', 'player_powers', 'active_powers', 'bets', 'game_requests', 'transactions', 'merchandise_redemptions')
        AND cmd IN ('INSERT', 'UPDATE', 'DELETE', 'ALL')
        AND (tablename, policyname) NOT IN (
          ('game_players', 'Solo admins pueden actualizar game_players'),
          ('game_players', 'service_role_update_game_players'),
          ('game_requests', 'Solo admins actualizan solicitudes'),
          ('merchandise_redemptions', 'Admins have full access to merchandise_redemptions')
        )
      )
      OR (
        tablename = 'profiles'
        AND cmd IN ('SELECT', 'ALL')
        AND policyname <> 'profiles_select_own_or_admin'
      )
    );

  IF v_unexpected_policies IS NOT NULL THEN
    RAISE EXCEPTION 'Policies that still expose player economy or private profiles: %', v_unexpected_policies;
  END IF;
END;
$close_direct_client_writes$;
