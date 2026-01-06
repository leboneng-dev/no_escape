import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppThemeController extends ChangeNotifier {
  // Constants to prevent typos
  static const String _key = "app_theme";
  static const String _light = "light";
  static const String _dark = "dark";
  static const String _system = "system";

  ThemeMode _mode = ThemeMode.system;
  SharedPreferences? _prefs;

  ThemeMode get mode => _mode;

  AppThemeController() {
    _init();
  }

  /// Initialize and load the theme from disk
  Future<void> _init() async {
    _prefs = await SharedPreferences.getInstance();
    final value = _prefs?.getString(_key);

    if (value != null) {
      _mode = _mapStringToMode(value);
      notifyListeners();
    }
  }

  /// Public method to update the theme
  Future<void> setTheme(ThemeMode mode) async {
    if (_mode == mode) return; // Optimization: Don't do work if nothing changed

    _mode = mode;
    notifyListeners();

    // Persist to disk
    _prefs ??= await SharedPreferences.getInstance();
    await _prefs?.setString(_key, _mapModeToString(mode));
  }

  // Helper methods to keep logic clean
  ThemeMode _mapStringToMode(String value) {
    switch (value) {
      case _light: return ThemeMode.light;
      case _dark: return ThemeMode.dark;
      default: return ThemeMode.system;
    }
  }

  String _mapModeToString(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light: return _light;
      case ThemeMode.dark: return _dark;
      case ThemeMode.system: return _system;
    }
  }
}