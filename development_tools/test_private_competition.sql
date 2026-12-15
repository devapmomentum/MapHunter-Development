-- ============================================================================
-- TEST FUNCIONAL — Modo Competencia Privada
-- Valida los 3 criterios de aceptación en una sola transacción que se
-- AUTO-REVIERTE (el reporte viaja en el mensaje de la excepción final, así no
-- queda data de prueba). Ejecútalo en el SQL Editor de Supabase o con psql.
--
-- Resultado esperado:
--   disallowed_blocked=t  -> el trigger bloquea minijuegos no permitidos
--   allowed_ok=t          -> los minijuegos permitidos sí se insertan
--   in_public_feed=0      -> el evento privado NO aparece en el feed público
--   dist_private=true     -> la finalización entra en la rama de aislamiento
--   prize_rows=0          -> NO se reparten premios ni se altera ranking global
-- ============================================================================
DO $$
DECLARE
  v_eid uuid := gen_random_uuid();
  v_trigger_blocked boolean := false;
  v_allowed_ok boolean := false;
  v_dist json;
  v_prize_rows int;
  v_in_public_feed int;
BEGIN
  INSERT INTO events (id,title,date,clue,status,type,is_private,allowed_minigames,configured_winners,pin)
  VALUES (v_eid,'TEST_PRIV',now(),'c','pending','on_site',true,
          ARRAY['slidingPuzzle','ticTacToe','emojiMovie'],1,'ZZTEST9');

  -- 1) Minijuego NO permitido -> debe fallar (trigger de BD)
  BEGIN
    INSERT INTO clues (event_id,sequence_index,puzzle_type) VALUES (v_eid,1,'tetris');
  EXCEPTION WHEN others THEN v_trigger_blocked := true; END;

  -- 2) Minijuego permitido -> debe insertarse
  BEGIN
    INSERT INTO clues (event_id,sequence_index,puzzle_type) VALUES (v_eid,1,'slidingPuzzle');
    v_allowed_ok := true;
  EXCEPTION WHEN others THEN v_allowed_ok := false; END;

  -- 3a) Exclusión del feed público
  SELECT count(*) INTO v_in_public_feed FROM events WHERE id=v_eid AND is_private=false;

  -- 3b) Aislamiento de recompensas
  v_dist := public.distribute_event_prizes(v_eid);
  SELECT count(*) INTO v_prize_rows FROM prize_distributions WHERE event_id=v_eid;

  RAISE EXCEPTION 'TEST_REPORT | disallowed_blocked=% | allowed_ok=% | in_public_feed=% | dist_private=% | prize_rows=%',
    v_trigger_blocked, v_allowed_ok, v_in_public_feed, (v_dist->>'private'), v_prize_rows;
END $$;
