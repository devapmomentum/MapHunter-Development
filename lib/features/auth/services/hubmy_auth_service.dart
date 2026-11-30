import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import '../../../core/services/hubmy/hubmy_bridge.dart';
import '../../../core/services/session_service.dart';

class HubmyLoginException implements Exception {
  final String message;
  HubmyLoginException(this.message);

  @override
  String toString() => message;
}

/// "Login con Hubmy" (SDK Auth) para la versión web.
///
/// 1. [startLogin] redirige a `{HUBMY_API_BASE}/v1/sdk/authorize`.
/// 2. Hubmy vuelve a la Edge Function `hubmy-auth/callback`, que valida la sesión
///    con la API key y redirige a la app con `#hubmy_th=<token_hash>&hubmy_st=&hubmy_jwt=`.
/// 3. web/index.html guarda esos parámetros y [completePendingLogin] los canjea
///    por una sesión de Supabase con `verifyOTP`.
///
/// Mientras haya sesión, se manda un heartbeat a Hubmy cada 30 s y en el
/// logout se cierra la sesión de Hubmy de esta app.
class HubmyAuthService {
  HubmyAuthService._();
  static final HubmyAuthService instance = HubmyAuthService._();

  static const _callbackKey = 'mh_hubmy_callback';
  static const _stateKey = 'mh_hubmy_state';
  static const _autoLoginKey = 'mh_hubmy_auto_login';
  static const _jwtKey = 'hubmy_session_jwt';
  static const _beatSeconds = 30;

  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  Timer? _heartbeatTimer;

  String get _appId => (dotenv.env['HUBMY_APP_ID'] ?? '').trim();
  String get _apiBase =>
      (dotenv.env['HUBMY_API_BASE'] ?? 'https://apidev.hubmy.app')
          .trim()
          .replaceAll(RegExp(r'/+$'), '');

  /// Solo web y con HUBMY_APP_ID configurado.
  bool get isEnabled => kIsWeb && _appId.isNotEmpty;

  bool get isInsideHubmy => isEnabled && HubmyBridge.isInsideHubmy;

  bool get hasPendingCallback =>
      isEnabled && HubmyBridge.sessionGet(_callbackKey) != null;

  /// Avisa a Hubmy que la primera pantalla ya se ve (quita su splash).
  void notifyReady() {
    if (kIsWeb) HubmyBridge.notifyReady();
  }

  /// Redirige al usuario a Hubmy para autorizar el login.
  void startLogin() {
    if (!isEnabled) {
      throw HubmyLoginException('El login con Hubmy no está disponible.');
    }
    final state = const Uuid().v4();
    HubmyBridge.sessionSet(_stateKey, state);
    final uri = Uri.parse('$_apiBase/v1/sdk/authorize').replace(
      queryParameters: {'app_id': _appId, 'state': state},
    );
    HubmyBridge.navigate(uri.toString());
  }

  /// Dentro de Hubmy, entra automáticamente (SSO) una sola vez por pestaña,
  /// para no entrar en bucle si el login falla o el usuario cierra sesión.
  /// Devuelve true si redirigió.
  bool tryAutoLogin() {
    if (!isInsideHubmy) return false;
    if (HubmyBridge.sessionGet(_autoLoginKey) != null) return false;
    HubmyBridge.sessionSet(_autoLoginKey, '1');
    startLogin();
    return true;
  }

  /// Canjea el callback pendiente por una sesión de Supabase.
  /// Devuelve el id del usuario, o null si no había callback.
  Future<String?> completePendingLogin() async {
    if (!isEnabled) return null;
    final raw = HubmyBridge.sessionGet(_callbackKey);
    if (raw == null) return null;
    HubmyBridge.sessionRemove(_callbackKey);
    final expectedState = HubmyBridge.sessionGet(_stateKey);
    HubmyBridge.sessionRemove(_stateKey);

    final Map<String, dynamic> data;
    try {
      data = Map<String, dynamic>.from(jsonDecode(raw) as Map);
    } catch (_) {
      throw HubmyLoginException('Respuesta de Hubmy inválida. Intenta de nuevo.');
    }

    final error = data['hubmy_error'] as String?;
    if (error != null && error.isNotEmpty) {
      throw HubmyLoginException(_messageForError(error));
    }

    final state = data['hubmy_st'] as String? ?? '';
    if (expectedState == null || state != expectedState) {
      throw HubmyLoginException(
          'La respuesta de Hubmy no corresponde a este intento de login. Intenta de nuevo.');
    }

    final tokenHash = data['hubmy_th'] as String?;
    if (tokenHash == null || tokenHash.isEmpty) {
      throw HubmyLoginException('Hubmy no devolvió una sesión válida.');
    }

    final supabase = Supabase.instance.client;
    final AuthResponse response;
    try {
      response = await supabase.auth.verifyOTP(
        type: OtpType.email,
        tokenHash: tokenHash,
      );
    } on AuthException catch (e) {
      debugPrint('HubmyAuthService: verifyOTP failed: ${e.message}');
      throw HubmyLoginException(
          'El acceso de Hubmy expiró o ya fue usado. Intenta de nuevo.');
    }

    final user = response.user ?? response.session?.user;
    if (user == null) {
      throw HubmyLoginException('No se pudo iniciar sesión con Hubmy.');
    }

    // Misma política que auth-service/login: una sola sesión activa.
    try {
      await supabase.auth.signOut(scope: SignOutScope.others);
    } catch (e) {
      debugPrint('HubmyAuthService: could not revoke other sessions: $e');
    }
    try {
      final sessionToken = await SessionService().generateAndSaveSessionToken();
      await supabase.rpc('set_current_session_id',
          params: {'p_session_id': sessionToken});
    } catch (e) {
      debugPrint('HubmyAuthService: failed to set current_session_id: $e');
    }

    final jwt = data['hubmy_jwt'] as String?;
    if (jwt != null && jwt.isNotEmpty) {
      await _storage.write(key: _jwtKey, value: jwt);
      _startHeartbeat();
    }

    return user.id;
  }

  /// Reanuda el heartbeat al abrir la app si ya había sesión con Hubmy.
  Future<void> resumeHeartbeatIfLoggedIn() async {
    if (!isEnabled) return;
    if (Supabase.instance.client.auth.currentSession == null) return;
    if (await _readJwt() != null) _startHeartbeat();
  }

  /// Cierra la sesión de Hubmy de esta app (no desloguea al usuario de Hubmy).
  Future<void> endSession() async {
    _stopHeartbeat();
    final jwt = await _readJwt();
    if (jwt == null) return;
    await _clearJwt();
    try {
      await http
          .post(
            Uri.parse('$_apiBase/v1/sdk/auth/logout'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'token': jwt}),
          )
          .timeout(const Duration(seconds: 5));
    } catch (e) {
      // Fire-and-forget: el JWT expira solo.
      debugPrint('HubmyAuthService: logout request failed: $e');
    }
  }

  void _startHeartbeat() {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = Timer.periodic(
      const Duration(seconds: _beatSeconds),
      (_) => _sendHeartbeat(),
    );
  }

  void _stopHeartbeat() {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = null;
  }

  Future<void> _sendHeartbeat() async {
    // Solo cuenta tiempo con la app en primer plano.
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    if (lifecycle != null && lifecycle != AppLifecycleState.resumed) return;

    final jwt = await _readJwt();
    if (jwt == null) {
      _stopHeartbeat();
      return;
    }

    try {
      final res = await http
          .post(
            Uri.parse('$_apiBase/v1/sdk/auth/heartbeat'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'token': jwt, 'beat_seconds': _beatSeconds}),
          )
          .timeout(const Duration(seconds: 10));
      final body = jsonDecode(res.body);
      final error = body is Map ? body['error'] : null;
      if (error == 'ERR_SESSION_EXPIRED' ||
          error == 'ERR_SESSION_ENDED' ||
          error == 'ERR_SESSION_INVALID') {
        // La sesión de Hubmy terminó: dejamos de medir, pero no sacamos al
        // jugador de la partida (su sesión de Supabase sigue siendo válida).
        debugPrint('HubmyAuthService: Hubmy session finished ($error)');
        await _clearJwt();
        _stopHeartbeat();
      }
    } catch (e) {
      debugPrint('HubmyAuthService: heartbeat failed: $e');
    }
  }

  Future<String?> _readJwt() async {
    try {
      return await _storage.read(key: _jwtKey);
    } catch (_) {
      return null;
    }
  }

  Future<void> _clearJwt() async {
    try {
      await _storage.delete(key: _jwtKey);
    } catch (_) {}
  }

  String _messageForError(String code) {
    switch (code) {
      case 'ERR_APP_NOT_PUBLISHED':
      case 'ERR_APP_NOT_BETA_TESTER':
        return 'MapHunter está en revisión en Hubmy y tu cuenta no está habilitada como beta tester.';
      case 'ERR_SESSION_EXPIRED':
      case 'ERR_SESSION_ENDED':
      case 'ERR_SESSION_INVALID':
      case 'ERR_MISSING_TOKEN':
        return 'La sesión de Hubmy expiró o no es válida. Intenta de nuevo.';
      case 'email_missing':
        return 'Tu cuenta de Hubmy no tiene un correo asociado.';
      case 'email_not_verified':
        return 'Verifica tu correo en Hubmy para poder entrar a MapHunter.';
      case 'account_linked_elsewhere':
        return 'Este correo ya está vinculado a otra cuenta de Hubmy.';
      case 'banned':
        return 'Tu cuenta ha sido suspendida permanentemente.';
      default:
        return 'No se pudo iniciar sesión con Hubmy ($code). Intenta de nuevo.';
    }
  }
}
