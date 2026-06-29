-- RPC para que el CREADOR elimine su propia competencia privada.
-- Valida que el llamante sea el dueño (created_by_admin_id) y que el evento sea
-- privado. El borrado del evento cascadea a game_players, clues, mall_stores,
-- prize_distributions, game_requests, etc. (todas con ON DELETE CASCADE).
--
-- Se usa desde "Mis competencias" (my_private_competitions_screen). Permitir el
-- borrado en cualquier estado (en espera / en curso / finalizada): es la
-- competencia del dueño.

CREATE OR REPLACE FUNCTION public.delete_private_competition(p_event_id uuid)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_event public.events%ROWTYPE;
BEGIN
  IF auth.uid() IS NULL THEN
    RETURN jsonb_build_object('success', false, 'error', 'AUTH_REQUIRED');
  END IF;

  SELECT * INTO v_event FROM public.events WHERE id = p_event_id;
  IF NOT FOUND THEN
    -- Idempotente: si ya no existe, lo tratamos como éxito.
    RETURN jsonb_build_object('success', true, 'event_id', p_event_id, 'already_deleted', true);
  END IF;

  IF NOT COALESCE(v_event.is_private, false) THEN
    RETURN jsonb_build_object('success', false, 'error', 'NOT_PRIVATE');
  END IF;

  IF v_event.created_by_admin_id IS DISTINCT FROM auth.uid()::text THEN
    RETURN jsonb_build_object('success', false, 'error', 'NOT_OWNER');
  END IF;

  DELETE FROM public.events WHERE id = p_event_id;

  RETURN jsonb_build_object('success', true, 'event_id', p_event_id);
END;
$$;

GRANT EXECUTE ON FUNCTION public.delete_private_competition(uuid) TO authenticated;
