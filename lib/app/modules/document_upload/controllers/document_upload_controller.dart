import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:job_app_by_ibrahim/app/config/api/api_enpoint.dart';
import '../../../core/service/api/api_service.dart';
import '../../../core/utils/log/app_log.dart';
import '../../../routes/app_pages.dart';

class DocumentUploadController extends GetxController {
  final nationalIdFile = Rxn<String>();
  final selfieFile = Rxn<String>();
  final certificateFile = Rxn<String>();
  final isLoading = false.obs;
  final ImagePicker _picker = ImagePicker();

  String ? userId;
  // void uploadNationalId() {
  //   // TODO: Implement file picker
  //   Get.snackbar(
  //     'File Picker',
  //     'National ID upload coming soon',
  //     snackPosition: SnackPosition.BOTTOM,
  //   );
  //   nationalIdFile.value = 'national_id.jpg';
  // }

  @override
  void onInit() {
    super.onInit();
    if(Get.arguments !=null){
      userId = Get.arguments['userId'];
    }
  }

  Future<void> uploadNationalId() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      nationalIdFile.value = image.path;
      appLog("Selected NID: ${image.path}");
    }
  }

  // void takeSelfie() {
  //   // TODO: Implement camera
  //   Get.snackbar(
  //     'Camera',
  //     'Selfie capture coming soon',
  //     snackPosition: SnackPosition.BOTTOM,
  //   );
  //   selfieFile.value = 'selfie.jpg';
  // }

  Future<void> takeSelfie() async {
    final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
    if (photo != null) {
      selfieFile.value = photo.path;
      appLog("Captured Selfie: ${photo.path}");
    }
  }

  // void uploadCertificate() {
  //   // TODO: Implement file picker
  //   Get.snackbar(
  //     'File Picker',
  //     'Certificate upload coming soon',
  //     snackPosition: SnackPosition.BOTTOM,
  //   );
  //   certificateFile.value = 'certificate.pdf';
  // }


  Future<void> uploadCertificate() async {
    final XFile? file = await _picker.pickImage(source: ImageSource.camera);
    if (file != null) {
      certificateFile.value = file.path;
      appLog("Selected Certificate: ${file.path}");
    }
  }

  // void continueToHome() {
  //   // Skip validation for now - allow continue without documents
  //   isLoading.value = true;
  //   Future.delayed(const Duration(seconds: 1), () {
  //     isLoading.value = false;
  //     Get.offAllNamed(Routes.SELECT_CATEGORY);
  //   });
  // }

  Future<void> continueToHome() async {
    if (selfieFile.value == null || nationalIdFile.value == null || certificateFile.value == null) {
      Get.snackbar('Required', 'Please take a selfie photo');
      return;
    }

    isLoading.value = true;
    try {



      var response = await ApiService.multipart(
        "${ApiEndPoint.uploadDocument}$userId",
        method: "PATCH",
        imagePath: selfieFile.value,
        imageName: "selfiePhoto",
        body: <String, String>{
          "nationalIdAndPassport": nationalIdFile.value ?? "",
          "certificate": certificateFile.value ?? "",
        },
      );

      if (response.isSuccess) {
        appLog("Profile updated successfully", source: "Upload");
        Get.offAllNamed(Routes.SELECT_CATEGORY,arguments: {'userId': userId});
      } else {
        Get.snackbar('Error', response.message ?? "Update Failed");
      }
    } catch (e) {
      appLog(e.toString(), source: "Upload Exception");
    } finally {
      isLoading.value = false;
    }
  }

}
