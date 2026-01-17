import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class RoleSelectionController extends GetxController {
  final selectedRole = ''.obs;

  void selectRole(String role) {
    selectedRole.value = role;
  }

  void continueToOtp() {
    if (selectedRole.value.isEmpty) {
      Get.snackbar(
        'Error',
        'Please select a role',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    Get.toNamed(Routes.SIGNUP, arguments: {'role': selectedRole.value});
  }
}
