import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class DocumentUploadController extends GetxController {
  final nationalIdFile = Rxn<String>();
  final selfieFile = Rxn<String>();
  final certificateFile = Rxn<String>();
  final isLoading = false.obs;

  void uploadNationalId() {
    // TODO: Implement file picker
    Get.snackbar(
      'File Picker',
      'National ID upload coming soon',
      snackPosition: SnackPosition.BOTTOM,
    );
    nationalIdFile.value = 'national_id.jpg';
  }

  void takeSelfie() {
    // TODO: Implement camera
    Get.snackbar(
      'Camera',
      'Selfie capture coming soon',
      snackPosition: SnackPosition.BOTTOM,
    );
    selfieFile.value = 'selfie.jpg';
  }

  void uploadCertificate() {
    // TODO: Implement file picker
    Get.snackbar(
      'File Picker',
      'Certificate upload coming soon',
      snackPosition: SnackPosition.BOTTOM,
    );
    certificateFile.value = 'certificate.pdf';
  }

  void continueToHome() {
    // Skip validation for now - allow continue without documents
    isLoading.value = true;
    Future.delayed(const Duration(seconds: 1), () {
      isLoading.value = false;
      Get.offAllNamed(Routes.SELECT_CATEGORY);
    });
  }
}
