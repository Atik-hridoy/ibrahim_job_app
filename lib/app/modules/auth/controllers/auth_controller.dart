import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class AuthController extends GetxController {
  final phoneController = TextEditingController();
  final countryCode = '+1'.obs;
  final countryFlag = '🇺🇸'.obs;
  final isLoading = false.obs;

  @override
  void onClose() {
    phoneController.dispose();
    super.onClose();
  }

  void updateCountryCode(String code, String flag) {
    countryCode.value = code;
    countryFlag.value = flag;
  }

  void continueWithPhone() {
    if (phoneController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter your phone number',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isLoading.value = true;
    // Simulate API call
    Future.delayed(const Duration(seconds: 1), () {
      isLoading.value = false;
      Get.toNamed(Routes.OTP);
    });
  }

  void goToSignUp() {
    Get.snackbar(
      'Sign Up',
      'Sign up functionality coming soon',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
