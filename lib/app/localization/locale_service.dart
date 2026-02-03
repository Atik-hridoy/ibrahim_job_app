import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LocaleService extends GetxService {
  static const String _storageKey = 'app_locale';
  final _storage = GetStorage();

  // Supported locales
  static const List<LocaleModel> supportedLocales = [
    LocaleModel(
      languageCode: 'en',
      countryCode: 'US',
      name: 'English',
      nativeName: 'English',
    ),
    LocaleModel(
      languageCode: 'ru',
      countryCode: 'RU',
      name: 'Russian',
      nativeName: 'Русский',
    ),
    LocaleModel(
      languageCode: 'ar',
      countryCode: 'SA',
      name: 'Arabic',
      nativeName: 'العربية',
    ),
    LocaleModel(
      languageCode: 'he',
      countryCode: 'IL',
      name: 'Hebrew',
      nativeName: 'עברית',
    ),
  ];

  // Default locale
  static const Locale fallbackLocale = Locale('en', 'US');

  @override
  void onInit() {
    super.onInit();
    _loadSavedLocale();
  }

  /// Load saved locale from storage
  void _loadSavedLocale() {
    final savedLocale = _storage.read(_storageKey);
    if (savedLocale != null) {
      final parts = savedLocale.toString().split('_');
      if (parts.length == 2) {
        Get.updateLocale(Locale(parts[0], parts[1]));
      }
    }
  }

  /// Get current locale
  Locale get currentLocale => Get.locale ?? fallbackLocale;

  /// Get current locale model
  LocaleModel get currentLocaleModel {
    final locale = currentLocale;
    return supportedLocales.firstWhere(
      (l) => l.languageCode == locale.languageCode,
      orElse: () => supportedLocales.first,
    );
  }

  /// Change app locale
  Future<void> changeLocale(String languageCode, String countryCode) async {
    final locale = Locale(languageCode, countryCode);
    await _storage.write(_storageKey, '${languageCode}_$countryCode');
    Get.updateLocale(locale);
  }

  /// Change locale by locale model
  Future<void> changeLocaleByModel(LocaleModel localeModel) async {
    await changeLocale(localeModel.languageCode, localeModel.countryCode);
  }

  /// Reset to default locale
  Future<void> resetLocale() async {
    await _storage.remove(_storageKey);
    Get.updateLocale(fallbackLocale);
  }

  /// Check if locale is RTL (Right-to-Left)
  bool isRTL(Locale locale) {
    return locale.languageCode == 'ar';
  }

  /// Get text direction for current locale
  TextDirection get textDirection {
    return isRTL(currentLocale) ? TextDirection.rtl : TextDirection.ltr;
  }
}

/// Model for locale information
class LocaleModel {
  final String languageCode;
  final String countryCode;
  final String name;
  final String nativeName;

  const LocaleModel({
    required this.languageCode,
    required this.countryCode,
    required this.name,
    required this.nativeName,
  });

  Locale get locale => Locale(languageCode, countryCode);

  String get localeString => '${languageCode}_$countryCode';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LocaleModel &&
        other.languageCode == languageCode &&
        other.countryCode == countryCode;
  }

  @override
  int get hashCode => languageCode.hashCode ^ countryCode.hashCode;
}
