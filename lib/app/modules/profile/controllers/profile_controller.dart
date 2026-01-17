import 'package:get/get.dart';

class ProfileController extends GetxController {
  // Observable variables
  final name = 'Ibrahim'.obs;
  final email = 'ibrahim@example.com'.obs;
  final isEditing = false.obs;




  // Business logic methods
  void toggleEdit() {
    isEditing.value = !isEditing.value;
  }

  void updateName(String newName) {
    name.value = newName;
  }

  void updateEmail(String newEmail) {
    email.value = newEmail;
  }

  void saveProfile() {
    isEditing.value = false;
    Get.snackbar(
      'Success',
      'Profile updated successfully',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
