import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  ThemeProvider(SharedPreferences prefs) {
    _loadThemeFromPrefs(prefs);
  }

  Future<void> _loadThemeFromPrefs(SharedPreferences prefs) async {
    int? themeIndex = prefs.getInt('theme_mode');
    if (themeIndex != null) {
      _themeMode = ThemeMode.values[themeIndex];
      notifyListeners();
    }
  }

  Future<void> toggleTheme(SharedPreferences prefs) async {
    if (_themeMode == ThemeMode.light) {
      _themeMode = ThemeMode.dark;
    } else if (_themeMode == ThemeMode.dark) {
      _themeMode = ThemeMode.system;
    } else {
      _themeMode = ThemeMode.light;
    }
    await prefs.setInt('theme_mode', _themeMode.index);
    notifyListeners();
  }

  Future<void> setTheme(ThemeMode mode, SharedPreferences prefs) async {
    _themeMode = mode;
    await prefs.setInt('theme_mode', _themeMode.index);
    notifyListeners();
  }
}