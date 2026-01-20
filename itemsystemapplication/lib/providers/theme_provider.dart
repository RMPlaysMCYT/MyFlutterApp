import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../config/constants.dart';

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  final StorageService _storage = StorageService();

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  ThemeProvider() {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    try {
      final theme = await _storage.getString(AppConstants.themeKey);
      if (theme == 'dark') {
        _themeMode = ThemeMode.dark;
      } else if (theme == 'light') {
        _themeMode = ThemeMode.light;
      } else {
        _themeMode = ThemeMode.system;
      }
      notifyListeners();
    } catch (e) {
      _themeMode = ThemeMode.system;
    }
  }

  Future<void> toggleTheme() async {
    if (_themeMode == ThemeMode.dark) {
      _themeMode = ThemeMode.light;
      await _storage.setString(AppConstants.themeKey, 'light');
    } else {
      _themeMode = ThemeMode.dark;
      await _storage.setString(AppConstants.themeKey, 'dark');
    }
    notifyListeners();
  }

  Future<void> setTheme(ThemeMode mode) async {
    _themeMode = mode;
    if (mode == ThemeMode.dark) {
      await _storage.setString(AppConstants.themeKey, 'dark');
    } else if (mode == ThemeMode.light) {
      await _storage.setString(AppConstants.themeKey, 'light');
    } else {
      await _storage.remove(AppConstants.themeKey);
    }
    notifyListeners();
  }
}