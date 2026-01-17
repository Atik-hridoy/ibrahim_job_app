import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class SignupController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final countryCode = '+1'.obs;
  final agreeToTerms = false.obs;
  final isLoading = false.obs;
  final selectedRole = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Get role from arguments
    if (Get.arguments != null && Get.arguments['role'] != null) {
      selectedRole.value = Get.arguments['role'];
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.onClose();
  }

  void toggleTerms() {
    agreeToTerms.value = !agreeToTerms.value;
  }

  void continueSignup() {
    if (nameController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter your full name',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }
    if (emailController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter your email',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }
    if (phoneController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter your phone number',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }
    if (!agreeToTerms.value) {
      Get.snackbar('Error', 'Please agree to Terms & Conditions',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    isLoading.value = true;
    Future.delayed(const Duration(seconds: 1), () {
      isLoading.value = false;
      Get.toNamed(Routes.OTP, arguments: {
        'source': 'signup',
        'role': selectedRole.value,
      });
    });
  }

  void continueWithGoogle() {
    Get.snackbar('Google Sign In', 'Google sign in coming soon',
        snackPosition: SnackPosition.BOTTOM);
  }

  void goToSignIn() {
    Get.back();
  }
}
