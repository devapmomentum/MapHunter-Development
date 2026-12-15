import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

String globalLanguageCode = 'es';

class LanguageProvider with ChangeNotifier {
  static const String _languageKey = 'selected_language';
  Locale _currentLocale = const Locale('es');

  LanguageProvider() {
    _loadLanguage();
  }

  Locale get currentLocale => _currentLocale;

  /// Idiomas soportados por la app. Debe coincidir con `supportedLocales`
  /// en `MaterialApp` y con los archivos `.arb` disponibles.
  static const List<String> supportedLanguages = ['es', 'en'];

  Future<void> _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_languageKey);

    // Primer arranque: si el usuario no ha elegido idioma, usamos el del
    // dispositivo cuando esté soportado; si no, caemos a español.
    final String languageCode;
    if (saved != null && supportedLanguages.contains(saved)) {
      languageCode = saved;
    } else {
      final deviceCode =
          WidgetsBinding.instance.platformDispatcher.locale.languageCode;
      languageCode = supportedLanguages.contains(deviceCode) ? deviceCode : 'es';
    }

    _currentLocale = Locale(languageCode);
    globalLanguageCode = languageCode;
    notifyListeners();
  }

  Future<void> setLanguage(String languageCode) async {
    if (_currentLocale.languageCode == languageCode) return;

    _currentLocale = Locale(languageCode);
    globalLanguageCode = languageCode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, languageCode);
    notifyListeners();
  }

  void toggleLanguage() {
    if (_currentLocale.languageCode == 'es') {
      setLanguage('en');
    } else {
      setLanguage('es');
    }
  }

  bool get isSpanish => _currentLocale.languageCode == 'es';
  bool get isEnglish => _currentLocale.languageCode == 'en';
}
