import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeProvider({
    bool initialIsDarkMode = false,
    SharedPreferences? prefs,
  })  : _isDarkMode = initialIsDarkMode,
        _prefs = prefs;

  static const String _prefsKey = 'is_dark_mode';

  final SharedPreferences? _prefs;
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  void setDarkMode(bool value) {
    if (_isDarkMode == value) return;
    _isDarkMode = value;
    _prefs?.setBool(_prefsKey, value);
    notifyListeners();
  }

  static Future<ThemeProvider> create() async {
    final prefs = await SharedPreferences.getInstance();
    final isDarkMode = prefs.getBool(_prefsKey) ?? false;
    return ThemeProvider(initialIsDarkMode: isDarkMode, prefs: prefs);
  }
}
