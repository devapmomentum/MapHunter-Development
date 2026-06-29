-- ============================================================================
-- COMPETENCIA PRIVADA — RLS de pistas (clues)
-- ----------------------------------------------------------------------------
-- Problema: al crear una competencia privada, un usuario NO admin inserta las
-- pistas directamente en `public.clues` (event_service.createCluesBatch). La
-- única política existente, "Solo admins gestionan pistas" (FOR ALL, solo
-- admins), bloquea ese INSERT con:
--   new row violates row-level security policy for table "clues" (42501).
--
-- La migración 20260623120000_private_competition_schema.sql habilitó a los
-- usuarios normales a crear/gestionar sus EVENTOS privados, pero no replicó el
-- permiso equivalente en `clues`. Esta migración corrige ese olvido.
--
-- Diseño: política PERMISIVA adicional que permite a un usuario autenticado
-- gestionar (SELECT/INSERT/UPDATE/DELETE) las pistas SOLO de eventos que sean
-- privados Y de su autoría (created_by_admin_id = auth.uid()). La política de
-- admins sigue vigente para todo lo demás (eventos públicos, etc.).
-- ============================================================================

DROP POLICY IF EXISTS "Owners manage clues of their private events" ON public.clues;
CREATE POLICY "Owners manage clues of their private events"
  ON public.clues
  FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1
      FROM public.events e
      WHERE e.id = clues.event_id
        AND e.is_private = true
        AND e.created_by_admin_id = auth.uid()::text
    )
  )
  WITH CHECK (
    EXISTS (
      SELECT 1
      FROM public.events e
      WHERE e.id = clues.event_id
        AND e.is_private = true
        AND e.created_by_admin_id = auth.uid()::text
    )
  );
