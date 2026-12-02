# MapHunter (Juego QR)

**Real Life RPG - Búsqueda del Tesoro Interactiva**

Juego de rol en la vida real ("Real World RPG") que combina búsqueda de pistas físicas mediante QR, minijuegos móviles y sabotajes entre jugadores en tiempo real, gestionado por un panel de administración centralizado.

Versión de la app: **1.1.1+7** (`version` en `pubspec.yaml`).

---

## Características principales

Estabilidad del núcleo del juego: los usuarios pueden entrar, salir y reanudar competencias masivas sin fricción.

1.  **Persistencia Absoluta:**
    *   Arreglo crítico en la detección de participantes. Ahora el sistema reconoce inequívocamente a los jugadores reincidentes usando su `Auth UUID`, eliminando el error de "Acceso Denegado" al volver a entrar.
    *   **Leaver Buster Inteligente:** El sistema de penalización se ha refinado para aplicar *solo* en minijuegos competitivos cortos, permitiendo libertad total de movimiento en el Evento Principal.
2.  **Integridad de Datos:**
    *   Normalización de base de datos mejorada (3NF).
    *   Uso estricto de Claves Foráneas (`Foreign Keys`) para garantizar que no existan estados "huérfanos".
3.  **Tiendas Configurables & QR:**
    *   Precios dinámicos, control de stock y validación de entrada física mediante QR.

---

## ⚖️ Análisis de Escalabilidad (10,000 Usuarios)

¿Puede este sistema soportar **10,000 jugadores simultáneos**?

### 🟢 Arquitectura (SÍ SOPORTA)
*   **Base de Datos (PostgreSQL):** La estructura normalizada (`game_players`, `game_requests`) está diseñada para escalar. Con los índices correctos (ya aplicados en las claves foráneas), Postgres maneja millones de filas sin problema.
*   **Backend (Stateless):** Las *Edge Functions* de Supabase (Deno) son efímeras y escalan automáticamente con la demanda. No hay un "servidor central" que se sature.
*   **Cliente (Flutter):** La app es ligera y reactiva, delegando el peso al servidor.

### ⚠️ Cuellos de Botella Potenciales (A CONSIDERAR)
Para llegar a 10,000 **concurrentes** (todos jugando al mismo segundo), se deben vigilar dos puntos:
1.  **Realtime (WebSockets):** Escuchar eventos (como "Me lanzaron un poder") consume conexiones.
    *   *Solución:* El código ya usa filtros (`eq('target_id', myId)`). Esto es CRITICO. Si cada cliente escuchara "todo", el sistema colapsaría. Con el filtro actual, es viable, pero requerirá un Plan Pro/Enterprise de Supabase para soportar 10k conexiones de socket abiertas.
2.  **Escrituras Simultáneas (Power Usage):** Si 5,000 personas atacan a la vez.
    *   *Solución:* La lógica de ataque está encolada en la base de datos (`insert`). Postgres maneja bien la concurrencia, pero se podría requerir un `PgBouncer` (Connection Pooling) si las conexiones directas exceden el límite.

**Veredicto:** La arquitectura de software **SÍ** está lista. La limitante será puramente de **infraestructura (Plan de Supabase)**, no de código.

---

## Tipos de evento y Modo Local (competencias privadas)

El modo privado funciona igual que un evento normal (monedas, poderes, banners,
minijuegos, realtime). La **única** diferencia es que es privado: se accede por
PIN/QR y no aparece en los feeds globales.

### Tipos de evento

| Tipo | Entrada | Inscripción (crea fila `game_players`) | Inicio | Monedas iniciales |
|------|---------|----------------------------------------|--------|-------------------|
| **Online público** | `HomeScreen` (feed) | RPC `join_online_paid_event` / `join_online_free_event` | Auto-arranca al alcanzar mínimo de jugadores | **400** (DEFAULT de tabla) |
| **Presencial público** | `HomeScreen` (feed) | `submitRequest` → admin aprueba → `createGamePlayer` | El admin pulsa INICIAR | **400** (DEFAULT de tabla) |
| **Privado / Local** | PIN o QR (`MODO LOCAL`) | RPC `join_private_event` (self-service, sin aprobación) | Solo el **creador** lo inicia; sin mínimo de jugadores | **400** (DEFAULT de tabla) |

Las monedas iniciales del modo privado usan el mismo `DEFAULT 400` de la tabla
desde `supabase/migrations/20260804164746_fix_private_competition_initial_coins.sql`.

El **MODO LOCAL** (`local_competition_hub_screen.dart`) no es un tercer modo de
juego: es la puerta de entrada a **competencias privadas**, que internamente son
`online` o `on_site` (presencial). Al entrar por PIN/QR, `HomeScreen` deriva el
modo desde el propio evento vía `AppModeProvider.configureForPrivateCompetition()`.

### Diferencias del modo privado (por diseño)

- **Acceso:** solo por PIN/QR. `fetchEvents` excluye `is_private = true` de los
  feeds globales (`event_service.dart`).
- **Inicio:** lo controla el creador (`created_by_admin_id = auth.uid()`); puede
  empezar solo, sin mínimo de jugadores.
- **Economía aislada:** `entry_fee = 0` (gratis) y las recompensas van a
  `private_competition_rewards`, no a la economía global de tréboles/retiros
  (`20260804164536_private_competition_reward_isolation.sql`).
- **Minijuegos permitidos:** `allowed_minigames` (whitelist configurable por el
  creador).
- **Tienda:** `store_mode` configurable (online = entrada directa; presencial =
  requiere escanear QR). La tienda de poderes con precios globales **siempre se
  crea** (`createDefaultOnlineStore`).

---

## 🛠️ Estructura Técnica

```
lib/
├── core/                   # Servicios, providers, repositorios, tema, seguridad y plantillas de correo
├── features/
│   ├── admin/              # Panel de administración
│   ├── auth/               # Autenticación, perfil y login con Hubmy
│   ├── events/             # Servicio de eventos
│   ├── game/               # Lógica del juego (QR, pistas, minijuegos, poderes)
│   ├── layouts/            # Pantallas contenedoras
│   ├── mall/               # Tiendas y compras
│   ├── social/             # Pantallas sociales
│   └── wallet/             # Monedero, pagos y retiros
├── l10n/                   # Traducciones (es, en)
├── shared/                 # Widgets, modelos y utilidades compartidas
├── main.dart               # Entrada de la app de jugadores
└── main_admin.dart         # Entrada de la app de administración
```

### Tecnologías
*   **Flutter 3.41.7** (la misma versión fijada en `build.sh` y `codemagic.yaml`)
*   **Supabase** (PostgreSQL, Auth, Realtime, Edge Functions)
*   **Provider** (State Management - Clean Architecture)
*   **Mobile Scanner** (QR Camera)

---

## 🔐 Seguridad - IP Hash Salt

El sistema de anti-cheat usa un hash de IP (`ip_hash`) en el backend para bloquear abusos sin almacenar la IP real.
Para proteger la privacidad, el hash se calcula con un salt secreto.

**Variable requerida (Edge Functions):**
- `IP_HASH_SALT`: cadena secreta usada para calcular `sha256(salt:ip)`.

**Beneficios:**
- Evita exponer la IP real en la base de datos.
- Dificulta la reconstruccion de IPs si se filtra la DB.
- Mantiene la capacidad de bloqueo por IP (anti-bot/multi-cuenta).

**Nota:** Si cambias el `IP_HASH_SALT`, los hashes previos dejan de coincidir.

---

## 🏗️ Compilar y Ejecutar (DEV vs PROD)

El **nombre visible** de la app se inyecta en tiempo de compilación según el archivo de
entorno que pases con `--dart-define-from-file`:

| Entorno | Archivo | Nombre en el dispositivo |
|---------|---------|--------------------------|
| Desarrollo | `env/dev.json` | **MapHunter Dev** |
| Producción | `env/prod.json` | **MapHunter** |

> Si no pasas el flag, el nombre por defecto es `MapHunter` (fallback de seguridad en `build.gradle.kts`).

La conexión a Supabase y las claves públicas se leen del `.env` de la raíz. Cópialo
desde `.env.example` y rellena solo valores públicos: ese archivo se empaqueta en la app.

### 0. Ver dispositivos disponibles
```bash
flutter devices
```
Cada dispositivo tiene un `id` que se usa con `-d` (ej: `-d linux`, `-d HAYD99ROBUCIPZMR`).

---

### 🐧 Debug en Linux (escritorio)

Útil para iterar rápido la UI/lógica. ⚠️ La cámara/escaneo QR (`mobile_scanner`)
puede no funcionar en escritorio; usa el teléfono para probar QR real.

```bash
# DEV (nombre "MapHunter Dev")
flutter run -d linux --dart-define-from-file=env/dev.json

# PROD (nombre "MapHunter")
flutter run -d linux --dart-define-from-file=env/prod.json
```

---

### 📱 Debug en teléfono Android (cable USB)

**Requisitos previos:** activar *Opciones de desarrollador* y *Depuración por USB* en el
teléfono, conectar el cable y aceptar la huella RSA. Verifica con `flutter devices`
(debe aparecer el móvil) o `adb devices`.

```bash
# DEV — hot reload en el teléfono conectado
flutter run -d HAYD99ROBUCIPZMR --dart-define-from-file=env/dev.json

# PROD
flutter run -d HAYD99ROBUCIPZMR --dart-define-from-file=env/prod.json
```
> Reemplaza `HAYD99ROBUCIPZMR` por el `id` que muestre `flutter devices`.
> Si solo hay un dispositivo móvil conectado puedes omitir `-d`.

Durante `flutter run`: pulsa **`r`** para *hot reload*, **`R`** para *hot restart*, **`q`** para salir.

---

### 📦 Generar APK instalable (build)

```bash
# APK de DEV (debug) → se instala como "MapHunter Dev"
flutter build apk --debug --dart-define-from-file=env/dev.json

# APK de PROD (release firmado) → se instala como "MapHunter"
flutter build apk --release --dart-define-from-file=env/prod.json
```
El APK queda en `build/app/outputs/flutter-apk/`.

Instalar el APK en el teléfono conectado por USB:
```bash
flutter install -d HAYD99ROBUCIPZMR
# o directamente con adb:
adb install -r build/app/outputs/flutter-apk/app-debug.apk
```

> ⚠️ **DEV y PROD comparten el mismo `applicationId`** (`com.morna.maphunter`), así que
> **no pueden coexistir** en el mismo teléfono: instalar uno reemplaza al otro.
> **No subas a Play Store un build compilado con `env/dev.json`** (se instala como "MapHunter Dev").

---

**¡Que comience la aventura! 🏆🎮**
