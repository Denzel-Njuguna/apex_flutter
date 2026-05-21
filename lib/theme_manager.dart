import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_theme.dart';

enum AppThemeMode { light, dark, system }

class ThemeManager extends ChangeNotifier {
  AppThemeMode _currentThemeMode = AppThemeMode.system;
  AppThemeMode get currentThemeMode => _currentThemeMode;
  ThemeManager() {
    _loadThemePreferences();
  }

  ThemeMode get themeMode {
    switch (_currentThemeMode) {
      case AppThemeMode.light:
        return ThemeMode.light;
      case AppThemeMode.dark:
        return ThemeMode.dark;
      case AppThemeMode.system:
        return ThemeMode.system;
    }
  }

  ThemeData getCurrentTheme(Brightness brightness) {
    return brightness == Brightness.dark
        ? AppTheme.darkTheme
        : AppTheme.lightTheme;
  }

  Future<void> setthememode(AppThemeMode mode) async {
    if (_currentThemeMode == mode) return;
    _currentThemeMode = mode;
    await _saveThemePreference();
    notifyListeners();
  }

  Future<void> _saveThemePreference() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme_mode', _currentThemeMode.name);
  }

  Future<void> _loadThemePreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final thememodestring = prefs.getString('theme_mode');
    if (thememodestring != null) {
      _currentThemeMode = AppThemeMode.values.firstWhere(
        (e) => e.name == thememodestring,
        orElse: () => AppThemeMode.system,
      );
    }
    notifyListeners();
  }
}
