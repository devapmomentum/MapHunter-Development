# Supabase de MapHunter

| Entorno | Proyecto | Para qué |
|---|---|---|
| **prod** | `hyjelngckvqoanckqwep` | Producción. **Es el esquema de referencia.** |
| **dev** | `dpgcterrszryrvywbnqo` | Pruebas con servicios reales (Hubmy, pagos). Su historial de migraciones no coincide con el repo. |
| **local** | Docker (`supabase start`) | Desarrollo diario: migraciones, RPCs, policies, lógica del juego. |

El CLI está fijado en la versión 2.93.0 en `package.json`, porque la v3 rechaza este `config.toml`. Instálalo una vez en la raíz del repo y úsalo con `npx supabase`:

```sh
npm install
npx supabase --version   # 2.93.0
```

Sin `npm install`, `npx supabase` descarga la última versión (v3) y falla. Para subir de versión se cambia `package.json` y se adapta `config.toml` (por ejemplo, en la v3 `[inbucket]` pasa a `[local_smtp]`). El `overrides` de `tar` corrige una vulnerabilidad de la versión que trae el CLI.

## Base local

### Primera vez

```sh
npm install              # instala el CLI fijado (solo la primera vez)
npx supabase start       # aplica supabase/migrations/* y luego supabase/seed.sql
cp .env.local .env       # la app Flutter apunta a la base local
flutter run -d chrome --web-port 8080
```

- **API:** `http://127.0.0.1:54421`
- **Studio:** `http://127.0.0.1:54423`
- **Correos** (recuperar contraseña, verificación): `http://127.0.0.1:54424`
- **Postgres:** `postgresql://postgres:postgres@127.0.0.1:54422/postgres`

Los puertos son los 544xx, y no los 543xx que trae Supabase por defecto, para no chocar con otros proyectos locales.

**Usuarios de prueba.** La contraseña de todos es `maphunter123`.

| Email | Rol |
|---|---|
| `admin@maphunter.local` | admin |
| `jugador1@maphunter.local` | user (500 tréboles, con avatar) |
| `jugador2@maphunter.local` | user (500 tréboles, con avatar) |

### Día a día

```sh
npx supabase start / stop                   # levantar y apagar (los datos se conservan)
npx supabase db reset                       # borrar todo y volver a migraciones + seed
npx supabase migration new <nombre>         # nueva migración
npx supabase functions serve --env-file supabase/functions/.env.local   # Edge Functions locales
```

Los crons que llaman a Edge Functions (`auto-online-event-tick`, `update-bcv-rate-job`) leen la URL y la clave del vault. El seed las deja apuntando a `functions serve`. Si no está corriendo, esas llamadas fallan sin consecuencias.

Para probar pagos con Stripe:

```sh
stripe listen --forward-to http://127.0.0.1:54421/functions/v1/stripe-webhook
```

El `whsec_...` que imprime va en `STRIPE_WEBHOOK_SECRET` de `supabase/functions/.env.local`.

### Qué no se prueba en local

- **Login con Hubmy:** Hubmy guarda una sola `callback_url` y exige HTTPS. Se prueba en dev.
- **Pago a Pago y PayPal reales:** dependen de webhooks y credenciales externas.

## De dónde sale el esquema

- `migrations/`: todas las migraciones aplicadas en prod, más las pendientes. Las que en prod se aplicaron sin archivo se recuperaron del historial de prod (`supabase_migrations.schema_migrations`):
  - `20260804162432` a `20260804175829`: columnas en inglés, competición privada y otras.
  - `20260804162000_minigame_chronological_order`: la tabla se había creado a mano en prod.
  - `20261126120000_sync_prod_drift`: funciones, triggers, permisos, buckets y crons que solo existían en prod.
- `seed.sql`: catálogos copiados de prod el 2026-11-30, sin datos personales: `app_config`, `app_settings`, `powers`, minijuegos, `transaction_plans`, `merchandise_items` y las últimas tasas de cambio. Además, los usuarios de prueba y el vault local.

**Comprobación (2026-11-30).** Una base creada desde cero con estas migraciones queda igual a prod en tablas, columnas, constraints, índices, policies, triggers, vistas, realtime, buckets y permisos. Diferencias que quedan:

- 65 funciones difieren solo en espacios o saltos de línea; el código es el mismo.
- Los crons `automate-online-events` (en prod lleva un JWT escrito en el comando) y `bcv-daily-rate-update` (en prod tiene marcadores sin reemplazar) no se copiaron a propósito.
- Lo de Hubmy (`20261127120000`) todavía no está en prod.

## Seguridad

`20261126130000_security_hardening` corrige cuatro problemas. Está aplicada en local y en dev; **en prod está pendiente**.

- El rol al registrarse ya no sale de los metadatos.
- Un usuario no puede cambiarse a sí mismo el rol, los tréboles, el estado, el nivel, etc.
- Solo el servidor puede ejecutar `add_clovers`.
- Se quitan los crons `bcv-daily-rate-update` y `automate-online-events`.

**Sigue abierto, y necesita una nueva versión de la app:** cualquier usuario con sesión puede leer el email, la cédula y el teléfono de todos los perfiles (la policy de lectura de `profiles` termina en `OR true`). La app lee nombres y avatares de otros jugadores directamente de `profiles` en estos lugares:

- `winner_celebration_screen.dart`
- `game_service.dart`
- `spectator_feed_provider.dart`
- `power_repository_impl.dart`
- `admin_service.dart`

Primero hay que pasar esas lecturas a una vista con solo las columnas públicas (como `profiles_public` en dev) y publicar la versión de la app. Después se restringe la policy.

## Antes del próximo `db push` a prod

En prod no están registradas `20260804162000` ni `20261126120000`, aunque su contenido ya existe allí. Hay dos opciones:

- Marcarlas como aplicadas, que es lo recomendado: `npx supabase migration repair --status applied 20260804162000 20261126120000 --linked`, con el repo vinculado a prod.
- O dejar que `db push` las ejecute. Se pueden ejecutar dos veces sin problema y no cambian nada.

Dev tiene registradas con **otros números de versión** las migraciones de la competición privada (`20260623…` a `20260703…`) y le faltan tablas del repo, por ejemplo `station_tokens`. Antes de usar `db push` en dev hay que ordenar su historial.
