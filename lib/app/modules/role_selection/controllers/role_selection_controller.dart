import 'package:get/get.dart';
import '../../../core/service/storage/storage_key.dart';
import '../../../core/service/storage/storage_service.dart';
import '../../../routes/app_pages.dart';

class RoleSelectionController extends GetxController {
  final selectedRole = ''.obs;

  void selectRole(String role) {
    selectedRole.value = role;
  }

  // void continueToOtp() {
  //   if (selectedRole.value.isEmpty) {
  //     Get.snackbar(
  //       'Error',
  //       'Please select a role',
  //       snackPosition: SnackPosition.BOTTOM,
  //     );
  //     return;
  //   }
  //
  //   Get.toNamed(Routes.SIGNUP, arguments: {'role': selectedRole.value});
  // }

  Future<void> continueToOtp() async {
    await LocalStorage.setString(LocalStorageKeys.token, selectedRole.value == 'job_seeker'
        ? "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY5NzIwNDIwNzJiYjg0MmYxNDA3M2M4MiIsInJvbGUiOiJFTVBMT1lFRSIsImVtYWlsIjoieGlnb2ppOTM0MUBkcmV0bmFyLmNvbSIsImlhdCI6MTc3MzExOTAzNywiZXhwIjoxODA0NjU1MDM3fQ.ybN5ACpoLJDO9WMyeGY3k0U1Nj5xribOo4rRJEZ_S1k"
        : "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY5NjYxYmQ1MzI1OWFhNmI1OTAzMTJkZSIsInJvbGUiOiJPV05FUiIsImVtYWlsIjoibmlqZWhvOTcwMEBmZWFuemllci5jb20iLCJpYXQiOjE3NzMxMTkwOTgsImV4cCI6MTgwNDY1NTA5OH0.Bo6VGJhnKTk14CP0shUZBwiteCxt-RjLN8vc5Om_bVg"); // স্ট্যাটিক ভেরিয়েবল আপডেট
    LocalStorage.token = await LocalStorage.getString(LocalStorageKeys.token);
    Get.toNamed(Routes.DOCUMENT_UPLOAD);
  }

}
