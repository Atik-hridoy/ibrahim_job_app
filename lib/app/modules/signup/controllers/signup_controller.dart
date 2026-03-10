import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_app_by_ibrahim/app/config/api/api_enpoint.dart';
import 'package:job_app_by_ibrahim/app/core/service/api/api_service.dart';
import '../../../core/service/storage/storage_key.dart';
import '../../../core/service/storage/storage_service.dart';
import '../../../core/utils/log/app_log.dart';
import '../../../routes/app_pages.dart';

class SignupController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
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

  Future<void> continueSignup()async{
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
    try{
      String apiRole = selectedRole.value == 'job_seeker' ? "EMPLOYEE" : "OWNER";
      Map<String,dynamic> body = {
        "fullName": nameController.text.trim(),
        "email": emailController.text.trim(),
        "mobileNumber": phoneController.text.trim(),
        "role": apiRole,
        "password": passwordController.text.trim(),
      };
      var response = await ApiService.post(ApiEndPoint.user,body: body);
      if(response.isSuccess){
        appLog(response.message, source: "Signup Success");
        await LocalStorage.setString(LocalStorageKeys.userRole, apiRole);
        await LocalStorage.setString(LocalStorageKeys.myEmail, emailController.text.trim());

        Get.snackbar('Success', response.message, snackPosition: SnackPosition.BOTTOM);

        Get.toNamed(Routes.OTP, arguments: {
          'source': 'signup',
          'role': apiRole,
          'email': emailController.text.trim(),
        });
      }else{
        Get.snackbar('Error', response.message, snackPosition: SnackPosition.BOTTOM);
      }
    }catch(e){
      appLog(e.toString(), source: "Signup Exception");
      Get.snackbar('Error', 'Something went wrong', snackPosition: SnackPosition.BOTTOM);
    }finally{
      isLoading.value = false;
    }

    // Future.delayed(const Duration(seconds: 1), () {
    //   isLoading.value = false;
    //   Get.toNamed(Routes.OTP, arguments: {
    //     'source': 'signup',
    //     'role': selectedRole.value,
    //   });
    // });
  }

  void continueWithGoogle() {
    Get.snackbar('Google Sign In', 'Google sign in coming soon',
        snackPosition: SnackPosition.BOTTOM);
  }

  void goToSignIn() {
    Get.back();
  }


}
