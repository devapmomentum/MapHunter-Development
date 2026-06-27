-- ============================================================================
-- MODO "COMPETENCIA LOCAL / PRIVADA"
-- Migración B: aislamiento de recompensas.
-- ----------------------------------------------------------------------------
-- En competencias privadas (events.is_private = true) la finalización debe:
--   * Registrar las posiciones locales (game_players.final_placement).
--   * Marcar el evento como completado.
--   * NO repartir el pot, NO cobrar comisión a tesorería, NO escribir en
--     wallet_ledger / prize_distributions y NO alterar profiles (clovers/XP).
-- Se parchean las DOS funciones que finalizan competencias.
-- ============================================================================

-- 1. distribute_event_prizes -------------------------------------------------
CREATE OR REPLACE FUNCTION public.distribute_event_prizes(p_event_id uuid)
 RETURNS json
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  v_event_record RECORD;
  v_participant_count INT;
  v_completed_count INT;
  v_distributable_pot NUMERIC;
  v_commission_amount NUMERIC;
  v_total_collected NUMERIC;
  v_winners RECORD;
  v_prize_amount NUMERIC;
  v_share NUMERIC;
  v_rank INT;
  v_distribution_results JSONB[] := ARRAY[]::JSONB[];
  v_shares NUMERIC[];
  v_treasury_user_id UUID;
BEGIN
  -- 1. Lock Event & Get Details
  SELECT * INTO v_event_record FROM events WHERE id = p_event_id FOR UPDATE;

  IF NOT FOUND THEN
    RETURN json_build_object('success', false, 'message', 'Evento no encontrado');
  END IF;

  -- ── AISLAMIENTO COMPETENCIA PRIVADA ───────────────────────────────────────
  -- Registra SOLO posiciones locales; sin pot, comisión, wallet ni ranking.
  IF COALESCE(v_event_record.is_private, false) THEN
    -- Asignar posiciones locales a todos los participantes (no espectadores)
    UPDATE game_players gp
    SET final_placement = ranked.pos
    FROM (
      SELECT id,
        ROW_NUMBER() OVER (
          ORDER BY completed_clues_count DESC, finish_time ASC NULLS LAST, last_active ASC NULLS LAST
        ) AS pos
      FROM game_players
      WHERE event_id = p_event_id
        AND status != 'spectator'
    ) AS ranked
    WHERE gp.id = ranked.id;

    -- Finalizar evento. winner_id = primer puesto local.
    UPDATE events
    SET status = 'completed',
        completed_at = NOW(),
        winner_id = (
          SELECT user_id FROM game_players
          WHERE event_id = p_event_id AND status != 'spectator'
          ORDER BY completed_clues_count DESC, finish_time ASC NULLS LAST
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
  -- ──────────────────────────────────────────────────────────────────────────

  -- 2. Idempotency Check
  IF EXISTS (SELECT 1 FROM prize_distributions WHERE event_id = p_event_id AND rpc_success = true) THEN
     RETURN json_build_object('success', true, 'message', 'Premios ya distribuidos previamente', 'race_completed', true, 'already_distributed', true);
  END IF;

  -- 3. Define Distribution Shares
  IF v_event_record.configured_winners = 1 THEN
    v_shares := ARRAY[1.0];
  ELSIF v_event_record.configured_winners = 2 THEN
    v_shares := ARRAY[0.70, 0.30];
  ELSE
    v_shares := ARRAY[0.50, 0.30, 0.20];
  END IF;

  -- 4. Count ALL Participants (excludes spectators)
  SELECT COUNT(*) INTO v_participant_count
  FROM game_players
  WHERE event_id = p_event_id
  AND status IN ('active', 'completed', 'banned', 'suspended', 'eliminated');

  IF v_participant_count = 0 THEN
    RETURN json_build_object('success', false, 'message', 'No hay participantes válidos');
  END IF;

  -- 4.5. Check if race is finished or if caller is admin
  SELECT COUNT(*) INTO v_completed_count
  FROM game_players
  WHERE event_id = p_event_id
  AND status = 'completed';

  IF v_completed_count < v_event_record.configured_winners AND v_completed_count < v_participant_count THEN
    -- Only admins can force distribute prizes before the race is finished
    IF (auth.role() != 'service_role') AND (NOT public.is_admin(auth.uid())) THEN
        RETURN json_build_object('success', false, 'message', 'La carrera aún no ha terminado o no tienes permisos para forzar la distribución.');
    END IF;
  END IF;

  -- 5. Finalize Event
  UPDATE events
  SET status = 'completed',
      completed_at = NOW(),
      winner_id = (SELECT user_id FROM game_players WHERE event_id = p_event_id AND status != 'spectator' ORDER BY completed_clues_count DESC, finish_time ASC LIMIT 1)
  WHERE id = p_event_id;

  -- 6. Assign final_placement to ALL non-spectator participants
  UPDATE game_players gp
  SET final_placement = ranked.pos
  FROM (
    SELECT id,
      ROW_NUMBER() OVER (
        ORDER BY completed_clues_count DESC, finish_time ASC NULLS LAST, last_active ASC NULLS LAST
      ) AS pos
    FROM game_players
    WHERE event_id = p_event_id
      AND status != 'spectator'
  ) AS ranked
  WHERE gp.id = ranked.id;

  -- 7. Calculate Pot and Commission
  v_total_collected := COALESCE(v_event_record.pot, 0);
  v_distributable_pot := floor(v_total_collected * 0.70);
  v_commission_amount := v_total_collected - v_distributable_pot;

  -- 7.1. Handle Treasury Commission (30%)
  IF v_commission_amount > 0 THEN
      -- Find treasury user by email
      SELECT id INTO v_treasury_user_id FROM profiles WHERE email = 'tesoreria@maphunter.com' LIMIT 1;

      IF v_treasury_user_id IS NOT NULL THEN
          -- Update Treasury Balance
          UPDATE profiles SET clovers = COALESCE(clovers, 0) + v_commission_amount WHERE id = v_treasury_user_id;

          -- Log to Ledger
          INSERT INTO public.wallet_ledger (user_id, amount, description, metadata)
          VALUES (
            v_treasury_user_id,
            v_commission_amount,
            'Comisión Plataforma (30%): ' || v_event_record.title,
            jsonb_build_object('type', 'commission', 'event_id', p_event_id, 'pot_total', v_total_collected)
          );
      END IF;
  END IF;

  IF v_distributable_pot <= 0 THEN
      RETURN json_build_object('success', true, 'message', 'Evento finalizado. Comisión cobrada, sin fondos para premios.', 'pot', v_total_collected, 'commission', v_commission_amount);
  END IF;

  -- 8. Select Winners (Top N) and distribute prizes (70%)
  v_rank := 0;

  FOR v_winners IN
    SELECT *
    FROM game_players
    WHERE event_id = p_event_id
    AND status IN ('active', 'completed')
    ORDER BY completed_clues_count DESC, finish_time ASC NULLS LAST
    LIMIT v_event_record.configured_winners
  LOOP
    v_rank := v_rank + 1;

    IF v_rank <= array_length(v_shares, 1) THEN
        v_share := v_shares[v_rank];
        v_prize_amount := floor(v_distributable_pot * v_share);

        IF v_prize_amount > 0 THEN
            -- A. Update User Wallet
            UPDATE profiles
            SET clovers = COALESCE(clovers, 0) + v_prize_amount
            WHERE id = v_winners.user_id;

            -- B. Record Distribution Log
            INSERT INTO prize_distributions
            (event_id, user_id, position, amount, pot_total, participants_count, entry_fee, rpc_success)
            VALUES
            (p_event_id, v_winners.user_id, v_rank, v_prize_amount, v_distributable_pot, v_participant_count, v_event_record.entry_fee, true);

            -- C. Log to Wallet Ledger
            INSERT INTO public.wallet_ledger (user_id, amount, description, metadata)
            VALUES (
              v_winners.user_id,
              v_prize_amount,
              'Premio Competencia: ' || v_event_record.title || ' (Posición ' || v_rank || ')',
              jsonb_build_object('type', 'event_prize', 'event_id', p_event_id, 'rank', v_rank)
            );

            -- D. Add to results
            v_distribution_results := array_append(v_distribution_results, jsonb_build_object(
                'user_id', v_winners.user_id,
                'rank', v_rank,
                'amount', v_prize_amount
            ));
        END IF;
    END IF;
  END LOOP;

  RETURN json_build_object(
    'success', true,
    'pot_total', v_total_collected,
    'distributable_pot', v_distributable_pot,
    'commission', v_commission_amount,
    'winners_count', v_rank,
    'results', v_distribution_results
  );

EXCEPTION WHEN OTHERS THEN
  RETURN json_build_object('success', false, 'message', SQLERRM);
END;
$function$;

-- 2. finish_race_and_distribute (ruta alternativa de pago directo) -----------
CREATE OR REPLACE FUNCTION public.finish_race_and_distribute(target_event_id uuid)
 RETURNS json
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
declare
  current_user_id uuid;
  event_record record;
  player_record record;
  participants_count integer;
  entry_fee integer;
  total_pot decimal;
  tier_name text;

  -- Shares
  p1_share decimal := 0;
  p2_share decimal := 0;
  p3_share decimal := 0;

  -- Leaderboard
  leaderboard_cursor refcursor;
  p_rank integer := 0;
  p_row record;
  prize_amount integer;

  results_json jsonb := '[]'::jsonb;
begin
  -- 1. Get Current User
  current_user_id := auth.uid();

  -- 2. Validate Event & Caller Status
  select * into event_record from events where id = target_event_id;

  if event_record.status = 'completed' then
    return json_build_object('success', true, 'message', 'Event already completed');
  end if;

  -- ── AISLAMIENTO COMPETENCIA PRIVADA ───────────────────────────────────────
  -- Registra posiciones locales; sin reparto de pot ni ranking global.
  if coalesce(event_record.is_private, false) then
    update game_players gp
    set final_placement = ranked.pos
    from (
      select id,
        row_number() over (
          order by completed_clues_count desc, last_completion_time asc nulls last
        ) as pos
      from game_players
      where event_id = target_event_id and status != 'spectator'
    ) as ranked
    where gp.id = ranked.id;

    update events set status = 'completed', completed_at = now(), winner_id = current_user_id
    where id = target_event_id;

    return json_build_object(
      'success', true,
      'private', true,
      'message', 'Competencia privada finalizada. Posiciones locales registradas; sin premios ni ranking global.'
    );
  end if;
  -- ──────────────────────────────────────────────────────────────────────────

  select * into player_record from game_players
  where event_id = target_event_id and user_id = current_user_id;

  if player_record is null then
     return json_build_object('success', false, 'message', 'Player not found in event');
  end if;

  -- 3. Calculate Pot
  entry_fee := coalesce(event_record.entry_fee, 0);

  select count(*) into participants_count
  from game_players
  where event_id = target_event_id
  and status in ('active', 'completed', 'banned', 'suspended', 'eliminated');

  total_pot := (participants_count * entry_fee) * 0.70;

  if total_pot <= 0 then
     update events set status = 'completed', completed_at = now() where id = target_event_id;
     return json_build_object('success', true, 'message', 'Event completed (No Pot)');
  end if;

  -- 4. Determine Tiers
  if participants_count < 5 then
    tier_name := 'Tier 1 (<5)';
    p1_share := 1.00;
  elsif participants_count < 10 then
    tier_name := 'Tier 2 (5-9)';
    p1_share := 0.70;
    p2_share := 0.30;
  else
    tier_name := 'Tier 3 (10+)';
    p1_share := 0.50;
    p2_share := 0.30;
    p3_share := 0.20;
  end if;

  -- 5. Fetch Leaderboard (TOP 3)
  open leaderboard_cursor for
    select user_id, completed_clues_count
    from game_players
    where event_id = target_event_id
    and status != 'spectator'
    order by completed_clues_count desc, last_completion_time asc
    limit 3;

  loop
    fetch leaderboard_cursor into p_row;
    exit when not found;

    p_rank := p_rank + 1;
    prize_amount := 0;

    if p_rank = 1 and p1_share > 0 then
       prize_amount := round(total_pot * p1_share);
    elsif p_rank = 2 and p2_share > 0 then
       prize_amount := round(total_pot * p2_share);
    elsif p_rank = 3 and p3_share > 0 then
       prize_amount := round(total_pot * p3_share);
    end if;

    if prize_amount > 0 then
       update profiles set clovers = coalesce(clovers, 0) + prize_amount where id = p_row.user_id;

       update game_players set clovers = prize_amount
       where event_id = target_event_id and user_id = p_row.user_id;

       results_json := results_json || jsonb_build_object('rank', p_rank, 'user', p_row.user_id, 'amount', prize_amount);
    end if;
  end loop;

  close leaderboard_cursor;

  -- 6. Close Event
  update events set status = 'completed', completed_at = now(), winner_id = current_user_id
  where id = target_event_id;

  return json_build_object(
    'success', true,
    'message', 'Event completed and prizes distributed',
    'pot', total_pot,
    'results', results_json
  );
end;
$function$;
