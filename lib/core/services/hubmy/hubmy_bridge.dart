/// Puente con el contenedor de Hubmy y con `window.mhHubmy` (definido en
/// web/index.html). En plataformas que no son web todo es no-op.
library;
export 'hubmy_bridge_stub.dart'
    if (dart.library.js_interop) 'hubmy_bridge_web.dart';
