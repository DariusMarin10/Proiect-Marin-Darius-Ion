import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// SettingsProvider = setări salvate local:
/// - dark mode
/// - limbă (ro/en)
class SettingsProvider extends ChangeNotifier {
  static const _keyDark = 'darkMode';
  static const _keyLocale = 'locale';


  bool darkMode = false;


  Locale locale = const Locale('ro');

  /// Încarcă setările din shared_preferences la pornire
  Future<void> load() async {
    final sp = await SharedPreferences.getInstance();

    darkMode = sp.getBool(_keyDark) ?? false;

    final code = sp.getString(_keyLocale) ?? 'ro';
    locale = Locale(code);

    notifyListeners();
  }

  /// Schimbă tema și salvează local
  Future<void> setDarkMode(bool value) async {
    darkMode = value;
    notifyListeners();

    final sp = await SharedPreferences.getInstance();
    await sp.setBool(_keyDark, value);
  }

  /// Schimbă limba și salvează local
  Future<void> setLocale(Locale value) async {
    locale = value;
    notifyListeners();

    final sp = await SharedPreferences.getInstance();
    await sp.setString(_keyLocale, value.languageCode);
  }
}
