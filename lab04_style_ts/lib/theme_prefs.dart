import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ThemePrefs {
  static const _storage = FlutterSecureStorage();
  static const _key = 'app_theme_mode';

  static Future<bool> loadThemeMode() async {
    try {
      final val = await _storage.read(key: _key);
      return val != 'light'; // Defaults to dark mode (true)
    } catch (_) {
      return true;
    }
  }

  static Future<void> saveThemeMode(bool isDark) async {
    try {
      await _storage.write(key: _key, value: isDark ? 'dark' : 'light');
    } catch (_) {
      // Ignore in widget test environments without platform channels
    }
  }
}