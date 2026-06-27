import 'package:flutter/foundation.dart';

enum GameMode {
  presencial,
  online,
  local,
}

class AppModeProvider with ChangeNotifier {
  GameMode? _selectedMode;

  /// Override del modo de tienda, independiente del modo de juego.
  /// - null  => la tienda sigue el modo de juego (`isOnlineMode`).
  /// - true  => la tienda se comporta como ONLINE (entrada directa, sin QR).
  /// - false => la tienda se comporta como PRESENCIAL (requiere escanear QR).
  ///
  /// Se usa en competencias privadas: una competencia presencial puede tener
  /// su tienda en modo online (o viceversa) según lo elija el creador.
  bool? _storeOnlineOverride;

  GameMode? get selectedMode => _selectedMode;

  bool get isOnlineMode => _selectedMode == GameMode.online;
  bool get isPresencialMode => _selectedMode == GameMode.presencial;
  bool get isLocalMode => _selectedMode == GameMode.local;

  /// Indica si la tienda debe comportarse como online (entrada directa).
  /// Por defecto sigue el modo de juego, salvo que exista un override.
  bool get isStoreOnline => _storeOnlineOverride ?? isOnlineMode;

  void setMode(GameMode mode) {
    _selectedMode = mode;
    // Al elegir un modo desde el selector, la tienda vuelve a seguir el juego.
    _storeOnlineOverride = null;
    notifyListeners();
  }

  /// Configura los modos de juego y tienda para una competencia privada.
  void configureForPrivateCompetition({
    required bool gameOnline,
    required bool storeOnline,
  }) {
    _selectedMode = gameOnline ? GameMode.online : GameMode.presencial;
    _storeOnlineOverride = storeOnline;
    notifyListeners();
  }

  void clearMode() {
    _selectedMode = null;
    _storeOnlineOverride = null;
    notifyListeners();
  }
}
