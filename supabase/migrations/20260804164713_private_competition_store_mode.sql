-- 1. Columna store_mode
ALTER TABLE public.events
  ADD COLUMN IF NOT EXISTS store_mode TEXT;

COMMENT ON COLUMN public.events.store_mode IS
  'Modo de tienda para competencias privadas: online | presencial. NULL para eventos públicos.';

-- 2. RLS: el creador de una competencia privada puede gestionar su tienda.
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policy
    WHERE polrelid = 'public.mall_stores'::regclass
      AND polname = 'Owner can insert stores for own private event'
  ) THEN
    CREATE POLICY "Owner can insert stores for own private event"
      ON public.mall_stores
      FOR INSERT
      TO authenticated
      WITH CHECK (
        EXISTS (
          SELECT 1 FROM public.events e
          WHERE e.id = mall_stores.event_id
            AND e.is_private = true
            AND e.created_by_admin_id = auth.uid()::text
        )
      );
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policy
    WHERE polrelid = 'public.mall_stores'::regclass
      AND polname = 'Owner can update stores for own private event'
  ) THEN
    CREATE POLICY "Owner can update stores for own private event"
      ON public.mall_stores
      FOR UPDATE
      TO authenticated
      USING (
        EXISTS (
          SELECT 1 FROM public.events e
          WHERE e.id = mall_stores.event_id
            AND e.is_private = true
            AND e.created_by_admin_id = auth.uid()::text
        )
      );
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policy
    WHERE polrelid = 'public.mall_stores'::regclass
      AND polname = 'Owner can delete stores for own private event'
  ) THEN
    CREATE POLICY "Owner can delete stores for own private event"
      ON public.mall_stores
      FOR DELETE
      TO authenticated
      USING (
        EXISTS (
          SELECT 1 FROM public.events e
          WHERE e.id = mall_stores.event_id
            AND e.is_private = true
            AND e.created_by_admin_id = auth.uid()::text
        )
      );
  END IF;
END $$;
