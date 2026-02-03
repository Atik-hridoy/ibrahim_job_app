import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../localization/locale_service.dart';
import '../../../../localization/translation_keys.dart';

class LanguageController extends GetxController {
  final LocaleService localeService = Get.find();
  
  final selectedLanguage = Rx<LocaleModel?>(null);

  @override
  void onInit() {
    super.onInit();
    selectedLanguage.value = localeService.currentLocaleModel;
  }

  void selectLanguage(LocaleModel language) {
    selectedLanguage.value = language;
  }

  Future<void> savePreference() async {
    if (selectedLanguage.value != null) {
      await localeService.changeLocaleByModel(selectedLanguage.value!);
      Get.snackbar(
        TranslationKeys.success.tr,
        '${TranslationKeys.language.tr}: ${selectedLanguage.value!.nativeName}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF10B981),
        colorText: Colors.white,
      );
      Get.back();
    }
  }

  void onBack() {
    Get.back();
  }
}
