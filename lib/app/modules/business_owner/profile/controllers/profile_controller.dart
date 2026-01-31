import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_app_by_ibrahim/app/routes/app_pages.dart';


class ProfileController extends GetxController {
  final userName = 'Ibrahim Ahmed'.obs;
  final rating = 4.8.obs;
  final jobsDone = 12.obs;
  final onTimePercentage = 98.obs;
  final penalties = 0.obs;

  void onPersonalInformation() {
    Get.toNamed(Routes.BUSINESS_OWNER_PERSONAL_INFO);
  }

  void onSecurity() {
    Get.toNamed(Routes.BUSINESS_OWNER_SECURITY);
  }

  void onNotificationSettings() {
    Get.toNamed(Routes.BUSINESS_OWNER_NOTIFICATION_SETTINGS);
  }

  void onPaymentMethod() {
    Get.toNamed(Routes.BUSINESS_OWNER_PAYMENT_METHOD);
  }

  void onTermsConditions() {
    Get.toNamed(Routes.BUSINESS_OWNER_TERMS_CONDITIONS);
  }

  void onPrivacyPolicy() {
    Get.toNamed(Routes.BUSINESS_OWNER_PRIVACY_POLICY);
  }

  void onFaq() {
    Get.toNamed(Routes.BUSINESS_OWNER_FAQ);
  }

  void onContactSupport() {
    Get.toNamed(Routes.BUSINESS_OWNER_SUPPORT_CHAT);
  }

  void onAboutUs() {
    Get.toNamed(Routes.BUSINESS_OWNER_ABOUT_US);
  }

  void onContactUs() {
    Get.toNamed(Routes.BUSINESS_OWNER_CONTACT_US);
  }

  void onLanguage() {
    Get.toNamed(Routes.BUSINESS_OWNER_LANGUAGE);
  }

  void onLogout() {
    Get.defaultDialog(
      title: 'Log Out',
      middleText: 'Are you sure you want to log out?',
      textConfirm: 'Log Out',
      textCancel: 'Cancel',
      confirmTextColor: Colors.white,
      buttonColor: const Color(0xFFE7000B),
      onConfirm: () {
        Get.back();
        Get.snackbar(
          'Logged Out',
          'You have been logged out successfully',
          snackPosition: SnackPosition.BOTTOM,
        );
      },
    );
  }
}
