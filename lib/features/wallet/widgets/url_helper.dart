/// Conditional export: uses dart:js_interop on web, no-op stub on native.
library;
export 'url_helper_stub.dart'
    if (dart.library.js_interop) 'url_helper_web.dart';
