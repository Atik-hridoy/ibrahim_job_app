import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonalInfoController extends GetxController {
  final isEditing = false.obs;
  
  // Form controllers
  final fullNameController = TextEditingController(text: 'Sarah Johnson');
  final emailController = TextEditingController(text: 'sarah.j@email.com');
  final phoneController = TextEditingController(text: '+1 (555) 123-4567');
  final streetController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final zipController = TextEditingController();
  final countryController = TextEditingController();

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    streetController.dispose();
    cityController.dispose();
    stateController.dispose();
    zipController.dispose();
    countryController.dispose();
    super.onClose();
  }

  void toggleEdit() {
    isEditing.value = !isEditing.value;
    if (!isEditing.value) {
      // Save changes
      Get.snackbar(
        'Success',
        'Personal information updated successfully',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void changeProfilePhoto() {
    Get.snackbar(
      'Coming Soon',
      'Profile photo change feature',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
