-- ============================================================================
-- MODO "COMPETENCIA LOCAL / PRIVADA"
-- Migración A: esquema, índice de PIN, configuración global y RLS.
-- ----------------------------------------------------------------------------
-- Decisiones de diseño (acordadas con el equipo):
--   * Se REUTILIZA la columna existente `events.pin` como código de acceso.
--     No se crea `access_pin` para evitar duplicar el flujo de QR/PDF que ya
--     codifica `EVENT:{event_id}:{pin}`.
--   * `is_private` nace en DEFAULT false para NO afectar a los eventos
--     existentes ni a la creación global de administradores. Solo el nuevo
--     flujo de torneo privado lo activa explícitamente.
--   * `max_clues_allowed` vive en `app_config` (modificable por el admin).
--   * `allowed_minigames` por defecto: slidingPuzzle, ticTacToe, emojiMovie.
-- ============================================================================

-- 1. Nuevas columnas en events ----------------------------------------------
ALTER TABLE public.events
  ADD COLUMN IF NOT EXISTS is_private boolean NOT NULL DEFAULT false,
  ADD COLUMN IF NOT EXISTS selected_clues_count integer,
  ADD COLUMN IF NOT EXISTS allowed_minigames text[] NOT NULL
    DEFAULT ARRAY['slidingPuzzle', 'ticTacToe', 'emojiMovie']::text[];

COMMENT ON COLUMN public.events.is_private IS
  'TRUE = competencia local/privada. Se oculta de los feeds globales y no otorga premios ni ranking global.';
COMMENT ON COLUMN public.events.selected_clues_count IS
  'Cantidad de pistas elegida por el creador del torneo privado.';
COMMENT ON COLUMN public.events.allowed_minigames IS
  'IDs (PuzzleType.dbValue) de los minijuegos habilitados. El resto se muestra con candado y no puede iniciarse.';

-- 2. Backfill de eventos existentes -----------------------------------------
-- Permanecen públicos (is_private=false ya aplicado por DEFAULT). Registramos
-- el número real de pistas que tienen para mantener consistencia.
UPDATE public.events e
SET selected_clues_count = COALESCE((
      SELECT COUNT(*) FROM public.clues c WHERE c.event_id = e.id
    ), 0)
WHERE e.selected_clues_count IS NULL;

-- 3. PIN único por evento privado -------------------------------------------
-- Índice único PARCIAL: solo aplica a competencias privadas con pin presente,
-- de modo que el acceso directo por PIN/QR sea inequívoco. Los eventos
-- públicos pueden seguir compartiendo o repitiendo PIN sin conflicto.
CREATE UNIQUE INDEX IF NOT EXISTS events_private_pin_unique_idx
  ON public.events (pin)
  WHERE is_private = true AND pin IS NOT NULL;

-- Búsqueda rápida del feed público (excluye privados).
CREATE INDEX IF NOT EXISTS events_public_feed_idx
  ON public.events (is_private, status, created_at DESC);

-- 4. Configuración global del admin: límite máximo de pistas -----------------
INSERT INTO public.app_config (key, value, description)
VALUES (
  'private_competition_config',
  jsonb_build_object(
    'max_clues_allowed', 20,
    'default_allowed_minigames',
      to_jsonb(ARRAY['slidingPuzzle', 'ticTacToe', 'emojiMovie'])
  ),
  'Configuración del modo Competencia Privada: límite máximo de pistas y set de minijuegos permitido por defecto. Modificable solo por administradores.'
)
ON CONFLICT (key) DO NOTHING;

-- 5. RLS: permitir que cualquier usuario autenticado cree torneos PRIVADOS ---
-- Las políticas existentes (admin/staff) siguen vigentes para eventos
-- públicos. Esta política permisiva adicional habilita a usuarios normales,
-- pero ÚNICAMENTE para insertar eventos marcados como privados y de su autoría.
DROP POLICY IF EXISTS "Users can create their own private events" ON public.events;
CREATE POLICY "Users can create their own private events"
  ON public.events
  FOR INSERT
  TO authenticated
  WITH CHECK (
    is_private = true
    AND created_by_admin_id = auth.uid()::text
  );

-- Permitir que el creador gestione (UPDATE/DELETE) su propio torneo privado.
DROP POLICY IF EXISTS "Owners can update their own private events" ON public.events;
CREATE POLICY "Owners can update their own private events"
  ON public.events
  FOR UPDATE
  TO authenticated
  USING (is_private = true AND created_by_admin_id = auth.uid()::text)
  WITH CHECK (is_private = true AND created_by_admin_id = auth.uid()::text);

DROP POLICY IF EXISTS "Owners can delete their own private events" ON public.events;
CREATE POLICY "Owners can delete their own private events"
  ON public.events
  FOR DELETE
  TO authenticated
  USING (is_private = true AND created_by_admin_id = auth.uid()::text);
