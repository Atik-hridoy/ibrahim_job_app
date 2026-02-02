import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BusinessOwnerPersonalInfoController extends GetxController {
  final fullNameController = TextEditingController(text: 'Sarah Johnson');
  final emailController = TextEditingController(text: 'sarah.j@email.com');
  final phoneController = TextEditingController(text: '+1 (555) 123-4567');
  final addressController = TextEditingController(text: 'New York, USA');
  final aboutBusinessController = TextEditingController();

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    aboutBusinessController.dispose();
    super.onClose();
  }

  void onChangeProfilePhoto() {
    Get.snackbar(
      'Change Photo',
      'Profile photo change functionality',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void onSaveChanges() {
    Get.back();
    Get.snackbar(
      'Success',
      'Personal information updated successfully',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF10B981),
      colorText: Colors.white,
    );
  }

  void onCancel() {
    Get.back();
  }
}
