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
      'flag': '🇸🇦',
    },
  ];

  void selectLanguage(String languageName) {
    selectedLanguage.value = languageName;
    Get.snackbar(
      'Language Changed',
      'Language changed to $languageName',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void onBack() {
    Get.back();
  }
}
