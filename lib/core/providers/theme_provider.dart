import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  static const String _themeKey = 'theme_mode';

  bool _isDarkMode = false;
  late SharedPreferences _prefs;

  bool get isDarkMode => _isDarkMode;

  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  ThemeProvider() {
    _loadThemeFromPrefs();
  }

  /// Initialize SharedPreferences and load saved theme
  Future<void> _loadThemeFromPrefs() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      _isDarkMode = _prefs.getBool(_themeKey) ?? false;
      notifyListeners();
    } catch (e) {
      // If SharedPreferences fails, default to light mode
      _isDarkMode = false;
      debugPrint('Error loading theme preference: $e');
    }
  }

  /// Toggle between light and dark theme
  Future<void> toggleTheme() async {
    _isDarkMode = !_isDarkMode;
    await _saveThemeToPrefs();
    notifyListeners();
  }

  /// Set specific theme mode
  Future<void> setThemeMode(bool isDark) async {
    if (_isDarkMode != isDark) {
      _isDarkMode = isDark;
      await _saveThemeToPrefs();
      notifyListeners();
    }
  }

  /// Save theme preference to SharedPreferences
  Future<void> _saveThemeToPrefs() async {
    try {
      await _prefs.setBool(_themeKey, _isDarkMode);
    } catch (e) {
      debugPrint('Error saving theme preference: $e');
    }
  }

  /// Get system theme mode
  bool get isSystemTheme {
    final brightness =
        WidgetsBinding.instance.platformDispatcher.platformBrightness;
    return brightness == Brightness.dark;
  }

  /// Set theme to follow system theme
  Future<void> setSystemTheme() async {
    _isDarkMode = isSystemTheme;
    await _saveThemeToPrefs();
    notifyListeners();
  }

  /// Clear theme preferences (for debugging/testing)
  Future<void> clearThemePreference() async {
    try {
      await _prefs.remove(_themeKey);
      _isDarkMode = false;
      notifyListeners();
    } catch (e) {
      debugPrint('Error clearing theme preference: $e');
    }
  }
}
