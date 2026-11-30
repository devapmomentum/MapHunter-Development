-- =============================================================================
-- Endurecimiento de seguridad (2026-11-30). No requiere cambios en la app.
--
-- 1. handle_new_user: el rol ya no se toma de los metadatos del registro.
--    Antes cualquiera podía hacer signUp con {"role":"admin"} usando la anon key.
-- 2. profiles: un usuario solo puede cambiar en su propia fila las columnas
--    que la app edita (nombre, email, teléfono, cédula, avatar, stripe_customer_id).
--    Antes podía ponerse role='admin' o clovers=999999 con un PATCH a /rest/v1.
--    Las RPC SECURITY DEFINER, el service_role y los admin no se ven afectados.
-- 3. add_clovers: la podía ejecutar cualquiera (incluso sin sesión) para sumar
--    tréboles a cualquier usuario. Nadie la usa; queda solo para service_role.
-- 4. Crons: se quitan dos jobs creados a mano en prod.
--    - bcv-daily-rate-update: tiene <PROJECT_REF>/<SERVICE_ROLE_KEY> sin reemplazar
--      y falla a diario; update-bcv-rate-job ya hace ese trabajo.
--    - automate-online-events: lleva un JWT escrito en el comando; el mismo trabajo
--      lo hace auto-online-event-tick leyendo la clave del vault.
--
-- Pendiente (requiere cambio en la app, ver supabase/README.md): la lectura de
-- profiles sigue abierta (OR true) porque la app lee nombres/avatares de otros
-- jugadores directamente de profiles.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. handle_new_user: rol siempre 'user'
-- -----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.handle_new_user()
  RETURNS trigger
  LANGUAGE plpgsql
  SECURITY DEFINER
  SET search_path TO 'public'
AS $function$
BEGIN
  INSERT INTO public.profiles (
    id,
    email,
    name,
    role,
    status,
    clovers,
    dni,
    phone
  )
  VALUES (
    NEW.id,
    NEW.email,
    COALESCE(NEW.raw_user_meta_data->>'name', ''),
    -- Nunca desde raw_user_meta_data: lo controla quien se registra.
    -- Los roles se asignan después, desde el panel admin.
    'user',
    'pending',
    0,
    NULLIF(NEW.raw_user_meta_data->>'cedula', ''),
    NULLIF(NEW.raw_user_meta_data->>'phone', '')
  );

  RETURN NEW;
END;
$function$;

-- -----------------------------------------------------------------------------
-- 2. Guard de columnas sensibles en profiles
-- -----------------------------------------------------------------------------
-- Se aplica solo a escrituras directas del cliente (rol authenticated/anon de
-- PostgREST) que no sean de un admin. No se aplica a:
--   * funciones SECURITY DEFINER (corren como su dueño, current_user = postgres);
--   * service_role (Edge Functions con la clave de servicio);
--   * escrituras hechas por otro trigger (pg_trigger_depth() > 1).
CREATE OR REPLACE FUNCTION public.protect_profile_sensitive_columns()
  RETURNS trigger
  LANGUAGE plpgsql
  SET search_path TO 'public'
AS $function$
DECLARE
  -- Columnas que el propio usuario puede editar (app y auth-service con su token).
  v_editable constant text[] := ARRAY[
    'name', 'email', 'phone', 'dni', 'avatar_id', 'avatar_url',
    'stripe_customer_id', 'updated_at', 'email_verified'
  ];
  v_changed text;
BEGIN
  IF current_user NOT IN ('authenticated', 'anon')
     OR pg_trigger_depth() > 1
     OR public.is_admin(auth.uid()) THEN
    RETURN NEW;
  END IF;

  IF TG_OP = 'INSERT' THEN
    -- El perfil lo crea handle_new_user; si el cliente inserta uno, sin privilegios.
    IF NEW.role IS DISTINCT FROM 'user'
       OR COALESCE(NEW.clovers, 0) <> 0
       OR NEW.status IN ('active', 'banned', 'suspended') THEN
      RAISE EXCEPTION 'No puedes crear un perfil con rol, saldo o estado propios'
        USING ERRCODE = '42501';
    END IF;
    RETURN NEW;
  END IF;

  -- email_verified solo puede bajar a false (al cambiar el email), nunca subir.
  IF NEW.email_verified IS TRUE AND OLD.email_verified IS NOT TRUE THEN
    RAISE EXCEPTION 'No puedes marcar tu email como verificado'
      USING ERRCODE = '42501';
  END IF;

  SELECT string_agg(n.key, ', ' ORDER BY n.key) INTO v_changed
  FROM jsonb_each(to_jsonb(NEW)) n
  JOIN jsonb_each(to_jsonb(OLD)) o USING (key)
  WHERE n.value IS DISTINCT FROM o.value
    AND n.key <> ALL (v_editable);

  IF v_changed IS NOT NULL THEN
    RAISE EXCEPTION 'No puedes modificar estos campos de tu perfil: %', v_changed
      USING ERRCODE = '42501';
  END IF;

  RETURN NEW;
END;
$function$;

DROP TRIGGER IF EXISTS protect_profile_sensitive_columns ON public.profiles;
CREATE TRIGGER protect_profile_sensitive_columns
  BEFORE INSERT OR UPDATE ON public.profiles
  FOR EACH ROW EXECUTE FUNCTION public.protect_profile_sensitive_columns();

-- -----------------------------------------------------------------------------
-- 3. add_clovers: solo servidor
-- -----------------------------------------------------------------------------
REVOKE EXECUTE ON FUNCTION public.add_clovers(uuid, integer) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.add_clovers(uuid, integer) TO service_role;

-- -----------------------------------------------------------------------------
-- 4. Crons rotos o con secretos en claro
-- -----------------------------------------------------------------------------
DO $$
BEGIN
  IF EXISTS (SELECT 1 FROM cron.job WHERE jobname = 'bcv-daily-rate-update') THEN
    PERFORM cron.unschedule('bcv-daily-rate-update');
  END IF;
  IF EXISTS (SELECT 1 FROM cron.job WHERE jobname = 'automate-online-events') THEN
    PERFORM cron.unschedule('automate-online-events');
  END IF;
END $$;
