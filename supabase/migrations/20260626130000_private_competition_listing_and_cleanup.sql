-- ============================================================================
-- MODO "COMPETENCIA LOCAL / PRIVADA"
-- Migración E: listado de "mis competencias" + auto-borrado tras finalizar.
-- ----------------------------------------------------------------------------
--   * get_my_private_competitions(): competencias privadas a las que el usuario
--     está unido. Las FINALIZADAS se muestran solo durante 1 hora (para ver al
--     ganador); luego se eliminan.
--   * delete_expired_private_competitions(): borra las privadas completadas con
--     más de 1 hora de antigüedad (CASCADE limpia clues/game_players/etc.).
--   * pg_cron: ejecuta la limpieza cada 10 minutos.
-- ============================================================================

-- 1. Listado de mis competencias privadas ------------------------------------
CREATE OR REPLACE FUNCTION public.get_my_private_competitions()
RETURNS TABLE (
  id                uuid,
  title             text,
  type              text,
  status            text,
  pin               text,
  participant_count bigint,
  completed_at      timestamptz,
  winner_id         uuid,
  winner_name       text,
  is_owner          boolean
)
LANGUAGE sql
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT
    e.id,
    e.title,
    e.type,
    e.status,
    e.pin,
    (SELECT COUNT(*) FROM public.game_players gp2
       WHERE gp2.event_id = e.id
         AND gp2.status NOT IN ('spectator', 'banned')) AS participant_count,
    e.completed_at,
    e.winner_id,
    (SELECT pr.name FROM public.profiles pr WHERE pr.id = e.winner_id) AS winner_name,
    (e.created_by_admin_id = auth.uid()::text) AS is_owner
  FROM public.events e
  WHERE e.is_private = true
    AND EXISTS (
      SELECT 1 FROM public.game_players gp
      WHERE gp.event_id = e.id
        AND gp.user_id = auth.uid()
    )
    -- Finalizadas: visibles solo durante 1 hora tras completarse.
    AND (
      e.status <> 'completed'
      OR e.completed_at IS NULL
      OR e.completed_at > (now() - interval '1 hour')
    )
  ORDER BY
    CASE e.status
      WHEN 'active'  THEN 0
      WHEN 'pending' THEN 1
      ELSE 2
    END,
    e.completed_at DESC NULLS LAST,
    e.date DESC;
$$;

GRANT EXECUTE ON FUNCTION public.get_my_private_competitions() TO authenticated;

-- 2. Limpieza de competencias privadas finalizadas (> 1 hora) ----------------
CREATE OR REPLACE FUNCTION public.delete_expired_private_competitions()
RETURNS integer
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_count integer;
BEGIN
  WITH del AS (
    DELETE FROM public.events
    WHERE is_private = true
      AND status = 'completed'
      AND completed_at IS NOT NULL
      AND completed_at < (now() - interval '1 hour')
    RETURNING id
  )
  SELECT COUNT(*) INTO v_count FROM del;
  RETURN v_count;
END;
$$;

GRANT EXECUTE ON FUNCTION public.delete_expired_private_competitions() TO service_role;

-- 3. Programación pg_cron (cada 10 minutos) ----------------------------------
-- Idempotente: si el job ya existe, lo eliminamos antes de recrearlo.
DO $$
BEGIN
  PERFORM cron.unschedule('delete-expired-private-competitions');
EXCEPTION WHEN OTHERS THEN
  NULL; -- el job no existía aún
END $$;

SELECT cron.schedule(
  'delete-expired-private-competitions',
  '*/10 * * * *',
  $$ SELECT public.delete_expired_private_competitions(); $$
);
