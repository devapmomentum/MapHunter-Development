import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'secure_local_storage.dart';

class SupabaseProjectGuard {
  static const String _lastSupabaseUrlKey = 'last_supabase_url';
  static const Set<String> _devicePreferenceKeys = {
    'selected_language',
    'is_dark_mode',
    'is_auto_theme',
    'last_seen_changelog_version',
  };

  static bool _isDevicePreference(String key) {
    return _devicePreferenceKeys.contains(key) ||
        key.startsWith('has_seen_tutorial_') ||
        (key.startsWith('seen_') && key.endsWith('_tutorial'));
  }

  static Future<void> clearSessionDataIfProjectChanged(
      String supabaseUrl) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final lastUrl = prefs.getString(_lastSupabaseUrlKey);
      if (lastUrl != null && lastUrl != supabaseUrl) {
        debugPrint('[GUARD] Supabase project changed, clearing session data');
        await SecureLocalStorage().removePersistedSession();
        final sessionBoundKeys =
            prefs.getKeys().where((key) => !_isDevicePreference(key)).toList();
        for (final key in sessionBoundKeys) {
          await prefs.remove(key);
        }
      }
      await prefs.setString(_lastSupabaseUrlKey, supabaseUrl);
    } catch (e) {
      debugPrint('[GUARD] Failed to run project change guard: $e');
    }

    await SecureLocalStorage.clearIfProjectChanged(supabaseUrl);
  }
}
