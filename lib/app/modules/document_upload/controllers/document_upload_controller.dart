import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/service/api/api_service.dart';
import '../../../core/service/storage/storage_service.dart';
import '../../../core/utils/log/app_log.dart';
import '../../../routes/app_pages.dart';

class DocumentUploadController extends GetxController {
  final nationalIdFile = Rxn<String>();
  final selfieFile = Rxn<String>();
  final certificateFile = Rxn<String>();
  final isLoading = false.obs;
  final ImagePicker _picker = ImagePicker();


  // void uploadNationalId() {
  //   // TODO: Implement file picker
  //   Get.snackbar(
  //     'File Picker',
  //     'National ID upload coming soon',
  //     snackPosition: SnackPosition.BOTTOM,
  //   );
  //   nationalIdFile.value = 'national_id.jpg';
  // }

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
    if (selfieFile.value == null) {
      Get.snackbar('Required', 'Please take a selfie photo');
      return;
    }

    isLoading.value = true;
    try {
      // ১. আপনার লগে Authorization header দেখা যাচ্ছে না।
      // তাই ম্যানুয়ালি হেডার তৈরি করে দেখা যাক।
      Map<String, String> customHeaders = {
        "Authorization": "Bearer ${LocalStorage.token}",
      };

      // ২. 'Unexpected field' এরর দূর করতে imageName পরিবর্তন করে দেখুন।
      // পোস্টম্যান অনুযায়ী এটি সম্ভবত 'image' অথবা 'profileImage' হওয়ার কথা।
      var response = await ApiService.multipart(
        "/user",
        method: "PATCH",
        imagePath: selfieFile.value,
        imageName: "image", // 'selfiePhoto' এর বদলে 'image' দিয়ে ট্রাই করুন
        body: <String, String>{},
        header: customHeaders, // ম্যানুয়ালি হেডার পাস করা হচ্ছে
      );

      if (response.isSuccess) {
        appLog("Profile updated successfully", source: "Upload");
        Get.offAllNamed(Routes.SELECT_CATEGORY);
      } else {
        // যদি এখনো এরর দেয়, তবে মেসেজটি দেখুন
        Get.snackbar('Error', response.message ?? "Update Failed");
      }
    } catch (e) {
      appLog(e.toString(), source: "Upload Exception");
    } finally {
      isLoading.value = false;
    }
  }

}
