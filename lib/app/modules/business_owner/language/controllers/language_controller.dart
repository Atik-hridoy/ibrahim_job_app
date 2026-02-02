import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguageController extends GetxController {
  final selectedLanguage = 'English'.obs;

  final languages = [
    {
      'code': 'en',
      'name': 'English',
      'nativeName': 'English',
      'flag': '🇺🇸',
    },
    {
      'code': 'ar',
      'name': 'Arabic',
      'nativeName': 'العربية',
      'flag': '🇦🇪',
    },
    {
      'code': 'ru',
      'name': 'Russian',
      'nativeName': 'Русский',
      'flag': '🇷🇺',
    },
    {
      'code': 'he',
      'name': 'Hebrew',
      'nativeName': 'עברית',
      'flag': '🇮🇱',
    },
  ];

  void selectLanguage(String languageName) {
    selectedLanguage.value = languageName;
  }

  void savePreference() {
    Get.snackbar(
      'Success',
      'Language preference saved: ${selectedLanguage.value}',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF10B981),
      colorText: Colors.white,
    );
    Get.back();
  }

  void onBack() {
    Get.back();
  }
}
