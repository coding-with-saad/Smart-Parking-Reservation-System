
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  static const String _themeKey = 'is_dark_mode';

  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  // Load previously saved theme
  Future<void> loadTheme() async {
    final preferences = await SharedPreferences.getInstance();

    final isDark = preferences.getBool(_themeKey) ?? false;

    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;

    notifyListeners();
  }

  // Toggle between light and dark mode
  Future<void> toggleTheme() async {
    _themeMode = isDarkMode ? ThemeMode.light : ThemeMode.dark;

    notifyListeners();

    final preferences = await SharedPreferences.getInstance();

    await preferences.setBool(_themeKey, isDarkMode);
  }

  // Set theme manually
  Future<void> setTheme(ThemeMode mode) async {
    _themeMode = mode;

    notifyListeners();

    final preferences = await SharedPreferences.getInstance();

    await preferences.setBool(_themeKey, isDarkMode);
  }
}
