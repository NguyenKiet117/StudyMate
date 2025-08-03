import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider extends ChangeNotifier {
  static const String _languageKey = 'language_code';
  static const String _countryKey = 'country_code';
  
  Locale _locale = const Locale('en', 'US');

  Locale get locale => _locale;

  LanguageProvider() {
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final languageCode = prefs.getString(_languageKey) ?? 'en';
      final countryCode = prefs.getString(_countryKey) ?? 'US';
      _locale = Locale(languageCode, countryCode);
      notifyListeners();
    } catch (e) {
      // Use English as fallback
      _locale = const Locale('en', 'US');
    }
  }

  Future<void> setLocale(Locale locale) async {
    if (_locale == locale) return;

    _locale = locale;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_languageKey, locale.languageCode);
      await prefs.setString(_countryKey, locale.countryCode ?? '');
    } catch (e) {
      // Handle error silently
    }
  }

  String get currentLanguage {
    switch (_locale.languageCode) {
      case 'en':
        return 'English';
      case 'vi':
        return 'Tiếng Việt';
      case 'ja':
        return '日本語';
      default:
        return 'English';
    }
  }

  List<Map<String, String>> get supportedLanguages => [
    {'code': 'en', 'name': 'English', 'native': 'English'},
    {'code': 'vi', 'name': 'Vietnamese', 'native': 'Tiếng Việt'},
    {'code': 'ja', 'name': 'Japanese', 'native': '日本語'},
  ];

  Locale getLocaleFromCode(String languageCode) {
    switch (languageCode) {
      case 'en':
        return const Locale('en', 'US');
      case 'vi':
        return const Locale('vi', 'VN');
      case 'ja':
        return const Locale('ja', 'JP');
      default:
        return const Locale('en', 'US');
    }
  }
} 