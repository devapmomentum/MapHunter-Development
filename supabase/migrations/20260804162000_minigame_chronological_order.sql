-- =============================================================================
-- Tabla del minijuego "orden cronológico".
-- En producción se creó a mano (no había migración). Este archivo la reproduce
-- tal como está en prod (hyjelngckvqoanckqwep) para que una base nueva tenga el
-- mismo esquema. Las columnas *_en las agrega 20260804162432.
-- Idempotente: en prod/dev, donde ya existe, no cambia nada.
-- =============================================================================
CREATE TABLE IF NOT EXISTS public.minigame_chronological_order (
  id          uuid        NOT NULL DEFAULT gen_random_uuid(),
  event_name  text        NOT NULL,
  year        integer     NOT NULL,
  description text,
  created_at  timestamptz NOT NULL DEFAULT timezone('utc'::text, now()),
  CONSTRAINT minigame_chronological_order_pkey PRIMARY KEY (id),
  CONSTRAINT minigame_chronological_order_event_name_key UNIQUE (event_name)
);

ALTER TABLE public.minigame_chronological_order ENABLE ROW LEVEL SECURITY;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public'
      AND tablename = 'minigame_chronological_order'
      AND policyname = 'Allow public read access for chronological order'
  ) THEN
    CREATE POLICY "Allow public read access for chronological order"
      ON public.minigame_chronological_order
      FOR SELECT TO public USING (true);
  END IF;
END $$;
