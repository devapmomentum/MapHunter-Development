import 'dart:js_interop';

import 'package:flutter/foundation.dart';

// Funciones JS definidas en web/index.html (`window.mhHubmy`).
@JS('mhHubmy')
external JSObject? get _mhHubmy;

@JS('mhHubmy.sessionGet')
external JSString? _sessionGet(JSString key);

@JS('mhHubmy.sessionSet')
external void _sessionSet(JSString key, JSString value);

@JS('mhHubmy.sessionRemove')
external void _sessionRemove(JSString key);

@JS('mhHubmy.isInsideHubmy')
external JSBoolean _isInsideHubmy();

@JS('mhHubmy.ready')
external void _ready();

@JS('mhHubmy.navigate')
external void _navigate(JSString url);

bool get _available => _mhHubmy != null;

class HubmyBridge {
  HubmyBridge._();

  static String? sessionGet(String key) {
    try {
      if (!_available) return null;
      return _sessionGet(key.toJS)?.toDart;
    } catch (e) {
      debugPrint('HubmyBridge.sessionGet error: $e');
      return null;
    }
  }

  static void sessionSet(String key, String value) {
    try {
      if (_available) _sessionSet(key.toJS, value.toJS);
    } catch (e) {
      debugPrint('HubmyBridge.sessionSet error: $e');
    }
  }

  static void sessionRemove(String key) {
    try {
      if (_available) _sessionRemove(key.toJS);
    } catch (e) {
      debugPrint('HubmyBridge.sessionRemove error: $e');
    }
  }

  static bool get isInsideHubmy {
    try {
      return _available && _isInsideHubmy().toDart;
    } catch (_) {
      return false;
    }
  }

  /// Quita la pantalla de carga de Hubmy (`hubmy:ready`).
  static void notifyReady() {
    try {
      if (_available) _ready();
    } catch (e) {
      debugPrint('HubmyBridge.notifyReady error: $e');
    }
  }

  /// Navega la pestaña/marco actual (necesario para el redirect de OAuth).
  static void navigate(String url) {
    if (_available) _navigate(url.toJS);
  }
}
