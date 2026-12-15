// =============================================================================
// hubmy-auth — callback del "Login con Hubmy" (SDK Auth)
//
// Flujo:
//   1. La app Flutter (web) redirige a
//        {HUBMY_API_BASE}/v1/sdk/authorize?app_id=...&state=<nonce>
//   2. Hubmy redirige aquí: GET /hubmy-auth/callback?session=<JWT>&user_id=&state=
//      (o POST con form si callback_method=POST).
//   3. Validamos la sesión contra Hubmy con la API key (solo servidor).
//   4. Buscamos/creamos el usuario de Supabase y lo vinculamos (profiles.hubmy_user_id).
//   5. Generamos un magic link de un solo uso y devolvemos su token_hash a la app
//      en el fragmento (#) de la URL, que nunca llega a los logs del servidor.
//   6. La app llama a verifyOTP(token_hash) y obtiene una sesión normal de Supabase.
//
// Despliegue (Hubmy redirige el navegador sin header Authorization):
//   supabase functions deploy hubmy-auth --no-verify-jwt
//
// Secrets:
//   HUBMY_API_KEY           hbm_app_...  (obligatoria)
//   HUBMY_APP_ID            app_...      (recomendada: rechaza sesiones de otra app)
//   HUBMY_API_BASE          https://apidev.hubmy.app (dev) | https://api.hubmy.app (prod)
//   HUBMY_APP_REDIRECT_URL  https://play.maphunter.online/
// =============================================================================

import { createClient, SupabaseClient } from "https://esm.sh/@supabase/supabase-js@2";

const HUBMY_API_BASE = (Deno.env.get("HUBMY_API_BASE") ?? "https://apidev.hubmy.app")
  .replace(/\/+$/, "");
const HUBMY_API_KEY = Deno.env.get("HUBMY_API_KEY") ?? "";
const HUBMY_APP_ID = Deno.env.get("HUBMY_APP_ID") ?? "";
const APP_REDIRECT_URL = Deno.env.get("HUBMY_APP_REDIRECT_URL") ??
  "https://play.maphunter.online/";

type HubmyUser = {
  id: string;
  email?: string;
  email_verified?: boolean;
  name?: string;
  display_name?: string;
  phone?: string;
};

class HubmyLoginError extends Error {
  constructor(public code: string, message?: string) {
    super(message ?? code);
  }
}

/** Redirige a la app con los parámetros en el fragmento (#), no en la query. */
function redirectToApp(params: Record<string, string>): Response {
  const url = new URL(APP_REDIRECT_URL);
  url.hash = new URLSearchParams(params).toString();
  return new Response(null, {
    status: 302,
    headers: {
      Location: url.toString(),
      "Cache-Control": "no-store",
      "Referrer-Policy": "no-referrer",
    },
  });
}

async function readCallbackParams(req: Request): Promise<Record<string, string>> {
  const url = new URL(req.url);
  const params: Record<string, string> = {};
  url.searchParams.forEach((v, k) => (params[k] = v));

  if (req.method === "POST") {
    const contentType = req.headers.get("content-type") ?? "";
    if (contentType.includes("form")) {
      const form = await req.formData();
      form.forEach((v, k) => {
        if (typeof v === "string") params[k] = v;
      });
    }
  }
  return params;
}

async function validateHubmySession(token: string) {
  const res = await fetch(
    `${HUBMY_API_BASE}/v1/sdk/auth/validate?token=${encodeURIComponent(token)}`,
    { headers: { Authorization: `Bearer ${HUBMY_API_KEY}` } },
  );

  let json: any = null;
  try {
    json = await res.json();
  } catch {
    throw new HubmyLoginError("hubmy_unavailable");
  }

  if (!res.ok || json?.error) {
    throw new HubmyLoginError(String(json?.error ?? `HTTP_${res.status}`), json?.message);
  }

  const user = json?.data?.user as HubmyUser | undefined;
  const session = json?.data?.session;
  if (!user?.id) throw new HubmyLoginError("ERR_SESSION_INVALID");
  if (HUBMY_APP_ID && session?.app_id && session.app_id !== HUBMY_APP_ID) {
    throw new HubmyLoginError("ERR_APP_MISMATCH");
  }
  return { user, session };
}

function sanitizeName(raw: string): string {
  const name = raw.replace(/\s+/g, " ").trim().slice(0, 50);
  return name.length > 0 ? name : "Cazador";
}

/**
 * Devuelve el id del usuario de Supabase vinculado a este usuario de Hubmy,
 * creándolo o vinculándolo por email si hace falta.
 */
async function resolveSupabaseUser(admin: SupabaseClient, hubmyUser: HubmyUser): Promise<string> {
  // 1. Ya vinculado
  const { data: linked, error: linkedError } = await admin
    .from("profiles")
    .select("id")
    .eq("hubmy_user_id", hubmyUser.id)
    .maybeSingle();
  if (linkedError) throw new HubmyLoginError("db_error", linkedError.message);
  if (linked?.id) return linked.id as string;

  // 2. Sin vínculo: necesitamos un email verificado por Hubmy para vincular/crear
  const email = (hubmyUser.email ?? "").trim().toLowerCase();
  if (!email) throw new HubmyLoginError("email_missing");
  if (hubmyUser.email_verified !== true) throw new HubmyLoginError("email_not_verified");

  let userId: string;

  const { data: existingId, error: lookupError } = await admin.rpc(
    "hubmy_find_auth_user_by_email",
    { p_email: email },
  );
  if (lookupError) throw new HubmyLoginError("db_error", lookupError.message);

  if (existingId) {
    userId = existingId as string;

    // Si la cuenta existente nunca confirmó su email, quien la registró no probó
    // ser dueño del correo: anulamos su contraseña antes de entregarla.
    const { data: existing } = await admin.auth.admin.getUserById(userId);
    if (existing?.user && !existing.user.email_confirmed_at) {
      const { error: secureError } = await admin.auth.admin.updateUserById(userId, {
        email_confirm: true,
        password: crypto.randomUUID() + crypto.randomUUID(),
      });
      if (secureError) throw new HubmyLoginError("link_failed", secureError.message);
    }
  } else {
    // El trigger handle_new_user crea el perfil con el nombre de user_metadata.
    // No mandamos el teléfono: tiene formato/unicidad propios y se completa luego.
    const { data: created, error: createError } = await admin.auth.admin.createUser({
      email,
      email_confirm: true,
      user_metadata: {
        name: sanitizeName(hubmyUser.display_name || hubmyUser.name || email.split("@")[0]),
        hubmy_user_id: hubmyUser.id,
      },
    });
    if (createError || !created?.user) {
      // Carrera: otro callback concurrente creó el usuario primero
      const { data: retryId } = await admin.rpc("hubmy_find_auth_user_by_email", { p_email: email });
      if (!retryId) throw new HubmyLoginError("create_failed", createError?.message);
      userId = retryId as string;
    } else {
      userId = created.user.id;
    }
  }

  // 3. Vincular (solo si el perfil no está ya vinculado a OTRA cuenta de Hubmy)
  const { data: profile, error: profileError } = await admin
    .from("profiles")
    .select("id, hubmy_user_id")
    .eq("id", userId)
    .maybeSingle();
  if (profileError) throw new HubmyLoginError("db_error", profileError.message);
  if (!profile) throw new HubmyLoginError("profile_missing");

  if (profile.hubmy_user_id && profile.hubmy_user_id !== hubmyUser.id) {
    throw new HubmyLoginError("account_linked_elsewhere");
  }
  if (!profile.hubmy_user_id) {
    const { error: updateError } = await admin
      .from("profiles")
      .update({ hubmy_user_id: hubmyUser.id, email_verified: true })
      .eq("id", userId)
      .is("hubmy_user_id", null);
    if (updateError) throw new HubmyLoginError("link_failed", updateError.message);
  }

  return userId;
}

const E164_PHONE = /^\+\d{7,15}$/;

function normalizeHubmyPhone(rawPhone?: string): string | null {
  const phone = (rawPhone ?? "").replace(/[\s.\-()]/g, "");
  return E164_PHONE.test(phone) ? phone : null;
}

async function saveHubmyPhoneIfMissing(
  admin: SupabaseClient,
  userId: string,
  rawPhone?: string,
): Promise<void> {
  const phone = normalizeHubmyPhone(rawPhone);
  if (!phone) return;

  const { data: phoneOwner, error: lookupError } = await admin
    .from("profiles")
    .select("id")
    .eq("phone", phone)
    .maybeSingle();
  if (lookupError || phoneOwner) return;

  const { error: updateError } = await admin
    .from("profiles")
    .update({ phone })
    .eq("id", userId)
    .or("phone.is.null,phone.eq.");
  if (updateError) {
    console.warn(`hubmy-auth: phone not saved user=${userId}`, updateError.message);
  }
}

async function handleCallback(req: Request): Promise<Response> {
  const params = await readCallbackParams(req);
  const state = params.state ?? "";
  const hubmyToken = params.session ?? "";

  try {
    if (!HUBMY_API_KEY) throw new HubmyLoginError("server_misconfigured", "Falta HUBMY_API_KEY");
    if (!hubmyToken) throw new HubmyLoginError("ERR_MISSING_TOKEN");

    const { user: hubmyUser } = await validateHubmySession(hubmyToken);

    const admin = createClient(
      Deno.env.get("SUPABASE_URL") ?? "",
      Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "",
      { auth: { persistSession: false, autoRefreshToken: false } },
    );

    const userId = await resolveSupabaseUser(admin, hubmyUser);

    // Mismas reglas que auth-service/login
    const { data: profile } = await admin
      .from("profiles")
      .select("status")
      .eq("id", userId)
      .maybeSingle();
    if (profile?.status === "banned") throw new HubmyLoginError("banned");

    await saveHubmyPhoneIfMissing(admin, userId, hubmyUser.phone);

    const { data: authUser, error: authUserError } = await admin.auth.admin.getUserById(userId);
    if (authUserError || !authUser?.user?.email) {
      throw new HubmyLoginError("user_missing", authUserError?.message);
    }

    // Magic link de un solo uso: la app lo canjea con verifyOTP(token_hash).
    const { data: link, error: linkError } = await admin.auth.admin.generateLink({
      type: "magiclink",
      email: authUser.user.email,
    });
    const tokenHash = link?.properties?.hashed_token;
    if (linkError || !tokenHash) throw new HubmyLoginError("link_failed", linkError?.message);

    console.log(`hubmy-auth: login ok user=${userId} hubmy=${hubmyUser.id}`);
    return redirectToApp({
      hubmy_th: tokenHash,
      hubmy_st: state,
      hubmy_jwt: hubmyToken,
    });
  } catch (e) {
    const code = e instanceof HubmyLoginError ? e.code : "unexpected";
    // Nunca logueamos el JWT completo
    console.error(`hubmy-auth: login failed code=${code}`, e instanceof Error ? e.message : e);
    return redirectToApp({ hubmy_error: code, hubmy_st: state });
  }
}

Deno.serve(async (req) => {
  const path = new URL(req.url).pathname.split("/").pop();

  if (path === "callback" && (req.method === "GET" || req.method === "POST")) {
    return await handleCallback(req);
  }

  return new Response(JSON.stringify({ error: "Not found" }), {
    status: 404,
    headers: { "Content-Type": "application/json" },
  });
});
