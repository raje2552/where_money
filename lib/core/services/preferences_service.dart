import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static const String keyLang = 'pref_language';
  static const String keyIsDarkMode = 'pref_is_dark_mode';
  static const String keyAccountMode = 'pref_account_mode'; // 'personal' or 'store'
  static const String keyCurrencyCode = 'pref_currency_code'; // 'SAR', 'USD', etc.

  static Future<String> getLanguage(String defaultValue) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyLang) ?? defaultValue;
  }

  static Future<void> setLanguage(String lang) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(keyLang, lang);
  }

  static Future<bool> getIsDarkMode(bool defaultValue) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(keyIsDarkMode) ?? defaultValue;
  }

  static Future<void> setIsDarkMode(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(keyIsDarkMode, isDark);
  }

  static Future<String> getAccountMode(String defaultValue) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyAccountMode) ?? defaultValue;
  }

  static Future<void> setAccountMode(String mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(keyAccountMode, mode);
  }

  static Future<String> getCurrencyCode(String defaultValue) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyCurrencyCode) ?? defaultValue;
  }

  static Future<void> setCurrencyCode(String code) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(keyCurrencyCode, code);
  }
}
