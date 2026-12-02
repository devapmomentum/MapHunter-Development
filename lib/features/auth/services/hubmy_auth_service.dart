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
import '../../../core/providers/language_provider.dart';
import '../../../core/services/session_service.dart';
import '../../../l10n/app_localizations.dart';

enum HubmyLoginFailure {
  unavailable,
  invalidResponse,
  stateMismatch,
  missingSession,
  accessExpired,
  signInFailed,
  notBetaTester,
  sessionInvalid,
  emailMissing,
  emailNotVerified,
  accountLinkedElsewhere,
  banned,
  unknown,
}

class HubmyLoginException implements Exception {
  final HubmyLoginFailure failure;
  final String? errorCode;
  HubmyLoginException(this.failure, {this.errorCode});

  factory HubmyLoginException.fromHubmyErrorCode(String code) {
    switch (code) {
      case 'ERR_APP_NOT_PUBLISHED':
      case 'ERR_APP_NOT_BETA_TESTER':
        return HubmyLoginException(HubmyLoginFailure.notBetaTester);
      case 'ERR_SESSION_EXPIRED':
      case 'ERR_SESSION_ENDED':
      case 'ERR_SESSION_INVALID':
      case 'ERR_MISSING_TOKEN':
        return HubmyLoginException(HubmyLoginFailure.sessionInvalid);
      case 'email_missing':
        return HubmyLoginException(HubmyLoginFailure.emailMissing);
      case 'email_not_verified':
        return HubmyLoginException(HubmyLoginFailure.emailNotVerified);
      case 'account_linked_elsewhere':
        return HubmyLoginException(HubmyLoginFailure.accountLinkedElsewhere);
      case 'banned':
        return HubmyLoginException(HubmyLoginFailure.banned);
      default:
        return HubmyLoginException(HubmyLoginFailure.unknown, errorCode: code);
    }
  }

  String localizedMessage(AppLocalizations l10n) {
    switch (failure) {
      case HubmyLoginFailure.unavailable:
        return l10n.hubmyErrorUnavailable;
      case HubmyLoginFailure.invalidResponse:
        return l10n.hubmyErrorInvalidResponse;
      case HubmyLoginFailure.stateMismatch:
        return l10n.hubmyErrorStateMismatch;
      case HubmyLoginFailure.missingSession:
        return l10n.hubmyErrorMissingSession;
      case HubmyLoginFailure.accessExpired:
        return l10n.hubmyErrorAccessExpired;
      case HubmyLoginFailure.signInFailed:
        return l10n.hubmyErrorSignInFailed;
      case HubmyLoginFailure.notBetaTester:
        return l10n.hubmyErrorNotBetaTester;
      case HubmyLoginFailure.sessionInvalid:
        return l10n.hubmyErrorSessionInvalid;
      case HubmyLoginFailure.emailMissing:
        return l10n.hubmyErrorEmailMissing;
      case HubmyLoginFailure.emailNotVerified:
        return l10n.hubmyErrorEmailNotVerified;
      case HubmyLoginFailure.accountLinkedElsewhere:
        return l10n.hubmyErrorAccountLinkedElsewhere;
      case HubmyLoginFailure.banned:
        return l10n.hubmyErrorBanned;
      case HubmyLoginFailure.unknown:
        return l10n.hubmyErrorUnknown(errorCode ?? '');
    }
  }

  @override
  String toString() =>
      localizedMessage(lookupAppLocalizations(Locale(globalLanguageCode)));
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
  String get _apiBase => (dotenv.env['HUBMY_API_BASE'] ?? '')
      .trim()
      .replaceAll(RegExp(r'/+$'), '');

  /// Solo web y con HUBMY_APP_ID y HUBMY_API_BASE configurados.
  bool get isEnabled => kIsWeb && _appId.isNotEmpty && _apiBase.isNotEmpty;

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
      throw HubmyLoginException(HubmyLoginFailure.unavailable);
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
      throw HubmyLoginException(HubmyLoginFailure.invalidResponse);
    }

    final error = data['hubmy_error'] as String?;
    if (error != null && error.isNotEmpty) {
      throw HubmyLoginException.fromHubmyErrorCode(error);
    }

    final state = data['hubmy_st'] as String? ?? '';
    if (expectedState == null || state != expectedState) {
      throw HubmyLoginException(HubmyLoginFailure.stateMismatch);
    }

    final tokenHash = data['hubmy_th'] as String?;
    if (tokenHash == null || tokenHash.isEmpty) {
      throw HubmyLoginException(HubmyLoginFailure.missingSession);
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
      throw HubmyLoginException(HubmyLoginFailure.accessExpired);
    }

    final user = response.user ?? response.session?.user;
    if (user == null) {
      throw HubmyLoginException(HubmyLoginFailure.signInFailed);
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
}
