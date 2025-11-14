import 'package:pmusic/core/extensions/null_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppCacheStorage {
  AppCacheStorage._();

  static const _showOnboarding = 'show_onboarding';
  static const _currentLanguage = 'current_language';

  static SharedPreferences? _storage;

  static Future<SharedPreferences> initialize() async =>
      _storage ??= await SharedPreferences.getInstance();

  static Future<void> setOnboardingShown() async {
    if (_storage.isNull) return;

    _storage!.setBool(_showOnboarding, true);
  }

  static bool get isOnboardingShown => _storage?.getBool(_showOnboarding) ?? false;

  static Future<void> setCurrentLanguage(String locale) async {
    if (_storage.isNull) return;

    _storage!.setString(_currentLanguage, locale);
  }

  static String get currentLanguage => _storage?.getString(_currentLanguage) ?? 'uz';
}
