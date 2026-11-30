# MapHunter en Hubmy: lo que falta

Actualizado: 2026-11-27

MapHunter tiene **dos apps**, pero **solo la web va en Hubmy**:

| | App web | App mobile (Android / iOS) |
|---|---|---|
| Qué es | Flutter web en `https://play.maphunter.online/` (Vercel) | App nativa Flutter (`com.map.hunter`) |
| Distribución | Hubmy: `MapHunter` (`map-hunter`), `app_01M8EP72RVGQVHTPF6HDV3BNXT`, hoy en **draft**, hosting `external` | Play Store y App Store (no va en Hubmy) |
| Login | Email y contraseña **+ Entrar con Hubmy** | Email y contraseña (sin Hubmy) |

Web y mobile comparten la misma base de datos de Supabase, así que un jugador tiene **una sola cuenta** y puede jugar en las dos. El código de Hubmy solo se activa en web (`kIsWeb`); las builds de mobile no lo usan.

---

## 0. Urgente (antes que todo lo demás)

- [ ] **Generar una nueva `PAGO_PAGO_API_KEY`.** La web en producción publica `assets/.env`, y ese archivo trae la clave de Pago a Pago y el resto de variables `PAGO_PAGO_*`. Cualquiera la puede descargar desde `https://play.maphunter.online/assets/.env`.
  - `build.sh` ya no las escribe en el `.env`. Aun así, la clave estuvo expuesta y hay que generar una nueva.
  - Guardar la clave nueva solo en los secrets de Supabase: `supabase secrets set PAGO_PAGO_API_KEY=...`.
  - Borrar las variables `PAGO_PAGO_*` del panel de Vercel.
  - Volver a desplegar la web y comprobar que `assets/.env` ya no las trae.

---

## 1. Lo que ya está hecho

**Código, sin commit todavía:**
- Migración `supabase/migrations/20261127120000_hubmy_login.sql`:
  - columna `profiles.hubmy_user_id` (única);
  - trigger que impide cambiarla desde el cliente;
  - función `hubmy_find_auth_user_by_email`, que solo puede usar el servidor.
- Edge Function `supabase/functions/hubmy-auth` (ruta `callback`): valida la sesión con Hubmy, vincula o crea al usuario y devuelve a la app un acceso de un solo uso.
- `auth-service`:
  - las cuentas de Hubmy no pueden cambiar su email;
  - pueden borrar su cuenta escribiendo "ELIMINAR" en vez de la contraseña.
- Flutter web:
  - botón **ENTRAR CON HUBMY**;
  - al volver de Hubmy, el splash completa el login;
  - SSO automático cuando la app corre dentro de Hubmy;
  - heartbeat a Hubmy cada 30 s y cierre de la sesión de Hubmy en el logout;
  - aviso `hubmy:ready` para quitar la pantalla de carga de Hubmy.
- `build.sh` solo escribe valores públicos en el `.env`.

**Configuración en Hubmy, ya aplicada:**
- `callback_url`: `https://hyjelngckvqoanckqwep.supabase.co/functions/v1/hubmy-auth/callback`
- `callback_method`: `GET`
- `session_ttl_min`: `1440` (24 h)
- Versión `1.0.5`

> El proyecto de Supabase de producción es `hyjelngckvqoanckqwep`; es el que usa la web publicada. El `shxbfwdapwbizxspicai` que aparece en `vercel.json` (regla `/terms`) es otro proyecto. Hay que confirmar si esa regla debería apuntar a producción.

---

## 2. Despliegue del backend

- [ ] Revisar el código y hacer commit en `dev`.
- [ ] Aplicar la migración en `hyjelngckvqoanckqwep` con `supabase db push`.
- [ ] Desplegar las funciones:
  ```sh
  supabase functions deploy hubmy-auth --no-verify-jwt   # Hubmy redirige sin token de Supabase
  supabase functions deploy auth-service                 # la usan web y mobile
  ```
- [ ] Secrets en Supabase:
  ```sh
  supabase secrets set \
    HUBMY_API_KEY=hbm_app_...        \
    HUBMY_APP_ID=app_01M8EP72RVGQVHTPF6HDV3BNXT \
    HUBMY_API_BASE=https://apidev.hubmy.app \
    HUBMY_APP_REDIRECT_URL=https://play.maphunter.online/
  ```
- [ ] Opcional: webhook `session.ended` para cerrar la sesión de MapHunter cuando el usuario cierre sesión desde Hubmy.

> Los cambios de `auth-service` también afectan a mobile. Una cuenta de Hubmy que abra la app de la tienda verá el email bloqueado en el perfil y borrará su cuenta escribiendo "ELIMINAR". Es el comportamiento buscado, pero hay que probarlo también en mobile.

---

## 3. App web en Hubmy

### 3.1 Configuración
- [ ] Variables en Vercel (Production y Preview) y en el `.env` local:
  ```
  HUBMY_APP_ID=app_01M8EP72RVGQVHTPF6HDV3BNXT
  HUBMY_API_BASE=https://apidev.hubmy.app
  ```
  Sin `HUBMY_APP_ID` el botón de Hubmy no aparece.
- [ ] Volver a desplegar en Vercel.

### 3.2 Pruebas
- [ ] Agregar beta testers en `dev.hubmy.app`. Mientras la app esté en draft, cualquier otro usuario recibe `ERR_APP_NOT_BETA_TESTER`.
- [ ] Usuario nuevo de Hubmy: se crea la cuenta, pide elegir avatar y entra.
- [ ] Usuario que ya tenía cuenta en MapHunter con el mismo email: se vincula y conserva su progreso.
- [ ] Usuario baneado: ve "Tu cuenta ha sido suspendida".
- [ ] Logout y volver a entrar.
- [ ] Borrar la cuenta escribiendo "ELIMINAR".
- [ ] El email aparece bloqueado en el perfil.
- [ ] Dentro de la **app móvil de Hubmy**: el SSO es automático, GPS y cámara (QR) funcionan, y la pantalla de carga de Hubmy se quita sola.
- [ ] Dentro de **`app.hubmy.app`** (Hubmy web, la app va en un marco): comprobar que el login funcione. Si el navegador no envía la cookie de Hubmy dentro del marco, el login fallará y habrá que abrir `authorize` en una ventana aparte.

### 3.3 Publicación
- [ ] Opcional: pantalla de carga propia en el portal de Hubmy (Editar app → Pantalla de carga). Si se configura, activar «Mi app avisa cuando está lista»; la app ya manda `hubmy:ready`.
- [ ] Opcional: pantalla completa en vertical (`window.hubmy.display.fullScreen()`). Hoy no está activada.
- [ ] **Paso a producción de Hubmy.** `apidev.hubmy.app` es el entorno de desarrollo. Al publicar hay que cambiar `HUBMY_API_BASE` a `https://api.hubmy.app`, tanto en los secrets como en Vercel, y usar la API key de producción.
- [ ] Sacar la app de draft cuando todo lo anterior funcione.

---

## 4. Impacto en la app mobile (tiendas)

La app mobile no se integra con Hubmy, pero comparte cuentas con la web. Hay que resolver esto:

### 4.1 Cuentas creadas con Hubmy no tienen contraseña
Quien se registró por primera vez con **Entrar con Hubmy** no tiene contraseña. Si luego baja la app de la tienda, no puede entrar con email y contraseña.

- [ ] **Solución que ya funciona sin cambios:** en mobile, usar **«¿Olvidaste tu contraseña?»** con el email de Hubmy. Llega el correo de recuperación, define una contraseña y entra. La cuenta sigue vinculada a Hubmy.
- [ ] Decidir si alcanza con eso o si se agrega algo más claro. Por ejemplo:
  - una opción **«Crear contraseña para la app móvil»** en el perfil web, solo para cuentas de Hubmy;
  - un aviso en el login mobile cuando el email pertenece a una cuenta de Hubmy.
- [ ] Probarlo en Android e iOS. En mobile, el correo de recuperación redirige a `io.supabase.maphunter://reset-password`:
  - **Android:** el esquema está registrado en `AndroidManifest.xml`.
  - **iOS:** `ios/Runner/Info.plist` **no tiene** `CFBundleURLTypes`, así que hay que agregar el esquema `io.supabase.maphunter`. Esto ya era un problema antes de Hubmy.

### 4.2 Una sola sesión activa por cuenta
La política de un solo dispositivo sigue igual: al entrar en web (con Hubmy o con contraseña) se cierra la sesión en mobile, y al revés.

- [ ] Confirmar que eso es lo deseado cuando el mismo jugador use Hubmy en web y la app de la tienda.

### 4.3 App Link de Android
`AndroidManifest.xml` tiene un App Link verificado (`autoVerify`) para **todo** `https://play.maphunter.online`. En un Android con la app de la tienda instalada, cuando Hubmy redirige a la web, el sistema podría abrir la app nativa en lugar del navegador. Los datos del login se perderían y el usuario quedaría en la app nativa sin sesión.

- [ ] Probar el login con Hubmy en Chrome Android con la app nativa instalada.
- [ ] Si pasa, limitar el App Link a rutas concretas (p. ej. `/app/*` o `/event/*`) o usar otro subdominio para la web de Hubmy.

> Dentro de la app móvil de Hubmy (WebView) no debería pasar, porque los WebViews no suelen abrir App Links.

### 4.4 Builds de tienda
- [ ] El `.env` de mobile no necesita `HUBMY_APP_ID`. Si se deja, no pasa nada: el botón de Hubmy solo aparece en web.
- [ ] Regresión en Android e iOS:
  - login y registro con email;
  - editar perfil;
  - borrar cuenta con contraseña;
  - logout.

---

## 5. Notas de diseño (por qué está hecho así)

- **La API key de Hubmy nunca llega al cliente.** El `.env` de Flutter es público en web, así que la validación se hace en la Edge Function.
- **La sesión de Supabase se entrega con un magic link de un solo uso.** La app lo canjea con `verifyOTP(token_hash)`, que caduca y no se puede reutilizar. Por eso RLS, RPCs y el resto del juego no cambian, y la misma cuenta funciona en mobile.
- **Los datos de regreso van después del `#` de la URL**, así que no quedan en los logs de los servidores. `index.html` los guarda y los borra de la barra de direcciones antes de que arranque Flutter, que usa el `#` para sus rutas.
- **Vincular por email solo si Hubmy dice que el correo está verificado.** Se busca en `auth.users`, no en `profiles.email`, que el propio usuario puede editar. Si la cuenta vieja nunca confirmó su correo, se le pone una contraseña aleatoria antes de vincularla, para que quien la registró no pueda seguir entrando.
- **Los usuarios creados con Hubmy no tienen cédula.** Se les pedirá antes de pagos o retiros (`hasCompletePaymentProfile`). Tampoco se copia el teléfono de Hubmy, porque tiene formato y unicidad propios.
- **Si la sesión de Hubmy vence** (24 h), solo se deja de mandar el heartbeat. El jugador no sale de la partida.

---

## 6. Preguntas abiertas

- [ ] ¿Alcanza con «¿Olvidaste tu contraseña?» para que los usuarios de Hubmy entren en la app de la tienda, o se agrega un flujo dedicado? (ver 4.1)
- [ ] ¿Se mantiene la política de una sola sesión entre web y mobile? (ver 4.2)
- [ ] ¿Se mantiene el registro con email y contraseña en la web de Hubmy, o dentro de Hubmy solo se ofrece **Entrar con Hubmy**? Hoy conviven. El panel de admin (`main_admin.dart`) sigue con email y contraseña.
