# 🎮 MapHunter (Juego QR) v2.2

**Real Life RPG - Búsqueda del Tesoro Interactiva**

Juego de rol en la vida real ("Real World RPG") que combina búsqueda de pistas físicas mediante QR, minijuegos móviles y sabotajes entre jugadores en tiempo real, gestionado por un panel de administración centralizado.

---

## 🚀 Estado Actual (v2.1)

**¡Robustez & Escalabilidad Mejorada!**
La versión 2.1 se centra en la estabilidad del núcleo del juego, asegurando que los usuarios puedan entrar, salir y reanudar competencias masivas sin fricción.

### ✅ Nuevas Mejoras (v2.1)
1.  **Persistencia Absoluta:**
    *   Arreglo crítico en la detección de participantes. Ahora el sistema reconoce inequívocamente a los jugadores reincidentes usando su `Auth UUID`, eliminando el error de "Acceso Denegado" al volver a entrar.
    *   **Leaver Buster Inteligente:** El sistema de penalización se ha refinado para aplicar *solo* en minijuegos competitivos cortos, permitiendo libertad total de movimiento en el Evento Principal.
2.  **Integridad de Datos:**
    *   Normalización de base de datos mejorada (3NF).
    *   Uso estricto de Claves Foráneas (`Foreign Keys`) para garantizar que no existan estados "huérfanos".
3.  **Tiendas Configurables & QR (Preservado de v2.0):**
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

## 🧩 Análisis: Tipos de Evento y el Modo Local (Competencias Privadas)

> Sección añadida para documentar cómo funciona cada tipo de evento, qué falla
> en el **Modo Local** (competencias privadas) respecto a los eventos normales,
> y el plan para que **todo funcione igual** (monedas, poderes, banners,
> minijuegos, realtime). El objetivo del modo privado es ser idéntico a un
> evento normal, con la **única** diferencia de que es privado (acceso por
> PIN/QR, no aparece en los feeds globales).

### Tipos de evento

| Tipo | Entrada | Inscripción (crea fila `game_players`) | Inicio | Monedas iniciales |
|------|---------|----------------------------------------|--------|-------------------|
| **Online público** | `HomeScreen` (feed) | RPC `join_online_paid_event` / `join_online_free_event` | Auto-arranca al alcanzar mínimo de jugadores | **400** (DEFAULT de tabla) |
| **Presencial público** | `HomeScreen` (feed) | `submitRequest` → admin aprueba → `createGamePlayer` | El admin pulsa INICIAR | **400** (DEFAULT de tabla) |
| **Privado / Local** | PIN o QR (`MODO LOCAL`) | RPC `join_private_event` (self-service, sin aprobación) | Solo el **creador** lo inicia; sin mínimo de jugadores | **0** ❌ (bug) |

El **MODO LOCAL** (`local_competition_hub_screen.dart`) no es un tercer modo de
juego: es la puerta de entrada a **competencias privadas**, que internamente son
`online` o `on_site` (presencial). Al entrar por PIN/QR, `HomeScreen` deriva el
modo desde el propio evento vía `AppModeProvider.configureForPrivateCompetition()`.

### 🐞 Fallas del Modo Local respecto a los eventos normales

1. **Monedas iniciales en 0 (BUG PRINCIPAL).**
   La tabla `game_players` define `coins bigint DEFAULT 400`. Los eventos
   normales **omiten** la columna `coins` al insertar
   (`createGamePlayer`, `join_online_paid_event`, `join_online_free_event`),
   por lo que el jugador entra con **400** monedas.
   En cambio, los RPC del modo privado **fuerzan `coins = 0`** explícitamente:
   - `join_private_event` → `INSERT ... VALUES (..., 'active', 0, 3, ...)`
     (`supabase/migrations/20260626120000_private_competition_join_and_start.sql:81`)
   - `start_event` (auto-inscripción del creador privado) → `coins = 0`
     (misma migración, línea ~157)
   - `start_event` (bulk-enroll) → `coins = 0` (línea ~183, y la versión previa
     en `20260310130000_start_event_bulk_enroll.sql:81`)

   **Consecuencia:** el participante de una competencia privada empieza sin
   monedas y **no puede comprar poderes** en la tienda (que sí existe), lo que
   a su vez hace que los poderes/sabotajes parezcan "no funcionar" en local.

2. **Efecto en cascada sobre poderes/banners.** No hay ninguna rama de código
   que desactive poderes, banners de patrocinador, minijuegos o realtime en modo
   local — usan exactamente la misma maquinaria que los eventos normales
   (`power_effect_provider.dart`, `sabotage_overlay.dart`,
   `game_stream_service.dart`, suscripciones realtime con filtro `target_id`).
   El motivo por el que "no funcionan" es **derivado del bug de monedas**: sin
   monedas no se compran poderes. Al corregir las monedas, poderes y sabotajes
   operan igual que en un evento normal.

### ✅ Diferencias que SÍ son por diseño (deben conservarse)

Estas NO son fallas; son las que hacen que la competencia sea "privada":

- **Acceso:** solo por PIN/QR. `fetchEvents` excluye `is_private = true` de los
  feeds globales (`event_service.dart:288`).
- **Inicio:** lo controla el creador (`created_by_admin_id = auth.uid()`); puede
  empezar solo, sin mínimo de jugadores.
- **Economía aislada:** `entry_fee = 0` (gratis) y las recompensas van a
  `private_competition_rewards`, no a la economía global de tréboles/retiros
  (`20260623120100_private_competition_reward_isolation.sql`).
- **Minijuegos permitidos:** `allowed_minigames` (whitelist configurable por el
  creador: `slidingPuzzle`, `ticTacToe`, `emojiMovie`).
- **Tienda:** `store_mode` configurable (online = entrada directa; presencial =
  requiere escanear QR). La tienda de poderes con precios globales **siempre se
  crea** (`createDefaultOnlineStore`).

### 🔧 Plan de corrección

Unificar la asignación de monedas iniciales para que el modo privado se comporte
igual que los eventos normales:

- **Migración nueva** que redefine `join_private_event` y `start_event` para
  **omitir la columna `coins`** en los `INSERT INTO game_players` (deja actuar el
  `DEFAULT 400` de la tabla, fuente única de verdad). Esto cubre las tres rutas:
  unión self-service, auto-inscripción del creador y bulk-enroll.
- **Data-fix idempotente** que actualiza a 400 las monedas de participantes
  `active` de competencias privadas **no finalizadas** que actualmente estén en 0
  (y que aún no hayan ganado/gastado monedas), para no romper partidas en curso.

Tras el fix, poderes, banners, minijuegos y realtime quedan operativos en el
modo local sin cambios adicionales, ya que nunca estuvieron desactivados a nivel
de código.

---

## 🛠️ Estructura Técnica

```
lib/
├── core/                   # Utilidades y configuración
├── features/
│   ├── admin/              # PANEL ADMIN
│   ├── auth/               # Autenticación
│   ├── game/               # Lógica del juego (QR, Pistas, Penalties)
│   └── mall/               # TIENDAS (Módulos de compra)
├── services/               # Supabase Services (Data Layer)
└── main.dart               # Entry Point
```

### Tecnologías
*   **Flutter 3.x**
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

En VS Code también están los perfiles **"Juego QR (DEV)"** y **"Juego QR (PROD)"**
en el menú *Run & Debug* (configurados en `.vscode/launch.json`).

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
> ⚠️ **No subas a Play Store un APK compilado con `env/dev.json`** (usa secretos de desarrollo).

---

**¡Que comience la aventura! 🏆🎮**
