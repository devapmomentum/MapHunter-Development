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
