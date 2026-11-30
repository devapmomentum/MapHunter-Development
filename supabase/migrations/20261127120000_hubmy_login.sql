-- =============================================================================
-- LOGIN CON HUBMY
--
-- 1. profiles.hubmy_user_id: vincula un perfil con su usuario de Hubmy (usr_...).
--    Lo escribe SOLO la Edge Function `hubmy-auth` (service_role).
-- 2. Trigger que impide que un usuario cambie hubmy_user_id desde el cliente.
--    La policy "Enable update for own profile" permite actualizar cualquier
--    columna del propio perfil; sin este guard alguien podría "reservar" el
--    hubmy_user_id de otra persona y recibir su login.
-- 3. hubmy_find_auth_user_by_email: busca en auth.users (no en profiles.email,
--    que el usuario puede editar) para vincular cuentas existentes por email.
-- =============================================================================

ALTER TABLE public.profiles
  ADD COLUMN IF NOT EXISTS hubmy_user_id text;

CREATE UNIQUE INDEX IF NOT EXISTS profiles_hubmy_user_id_key
  ON public.profiles (hubmy_user_id)
  WHERE hubmy_user_id IS NOT NULL;

-- -----------------------------------------------------------------------------
-- Guard: solo service_role (o un superusuario en SQL directo) puede tocar hubmy_user_id
-- -----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.protect_profile_hubmy_user_id()
  RETURNS trigger
  LANGUAGE plpgsql
  SET search_path = 'public'
AS $function$
DECLARE
  v_role text := coalesce(auth.role(), current_setting('role', true));
BEGIN
  IF TG_OP = 'INSERT' THEN
    IF NEW.hubmy_user_id IS NOT NULL AND v_role IN ('authenticated', 'anon') THEN
      RAISE EXCEPTION 'hubmy_user_id solo puede asignarse desde el servidor';
    END IF;
  ELSIF NEW.hubmy_user_id IS DISTINCT FROM OLD.hubmy_user_id
        AND v_role IN ('authenticated', 'anon') THEN
    RAISE EXCEPTION 'hubmy_user_id solo puede modificarse desde el servidor';
  END IF;
  RETURN NEW;
END;
$function$;

DROP TRIGGER IF EXISTS protect_profile_hubmy_user_id ON public.profiles;
CREATE TRIGGER protect_profile_hubmy_user_id
  BEFORE INSERT OR UPDATE OF hubmy_user_id ON public.profiles
  FOR EACH ROW EXECUTE FUNCTION public.protect_profile_hubmy_user_id();

-- -----------------------------------------------------------------------------
-- Lookup de auth.users por email (solo service_role)
-- -----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.hubmy_find_auth_user_by_email(p_email text)
  RETURNS uuid
  LANGUAGE sql
  STABLE
  SECURITY DEFINER
  SET search_path = ''
AS $function$
  SELECT u.id
  FROM auth.users u
  WHERE lower(u.email) = lower(trim(p_email))
  LIMIT 1;
$function$;

REVOKE ALL ON FUNCTION public.hubmy_find_auth_user_by_email(text) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.hubmy_find_auth_user_by_email(text) FROM anon, authenticated;
GRANT EXECUTE ON FUNCTION public.hubmy_find_auth_user_by_email(text) TO service_role;
