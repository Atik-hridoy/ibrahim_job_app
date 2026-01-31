import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async';
import '../../../routes/app_pages.dart';

class OtpController extends GetxController {
  final List<TextEditingController> otpControllers = List.generate(
    6,
    (index) => TextEditingController(),
  );
  
  final List<FocusNode> focusNodes = List.generate(
    6,
    (index) => FocusNode(),
  );

  final isLoading = false.obs;
  final resendTimer = 56.obs;
  Timer? _timer;
  final source = 'auth'.obs; // 'auth' for sign in, 'signup' for sign up
  final role = ''.obs; // User role from signup

  @override
  void onInit() {
    super.onInit();
    // Get source and role from arguments
    if (Get.arguments != null) {
      if (Get.arguments['source'] != null) {
        source.value = Get.arguments['source'];
      }
      if (Get.arguments['role'] != null) {
        role.value = Get.arguments['role'];
      }
    }
    // Debug: Print received values
    print('OTP Controller - Source: ${source.value}, Role: ${role.value}');
    startResendTimer();
  }

  @override
  void onClose() {
    for (var controller in otpControllers) {
      controller.dispose();
    }
    for (var node in focusNodes) {
      node.dispose();
    }
    _timer?.cancel();
    super.onClose();
  }

  void startResendTimer() {
    resendTimer.value = 56;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (resendTimer.value > 0) {
        resendTimer.value--;
      } else {
        timer.cancel();
      }
    });
  }

  void onOtpChanged(int index, String value) {
    if (value.isNotEmpty && index < 5) {
      focusNodes[index + 1].requestFocus();
    }
    
    // Check if all fields are filled
    if (index == 5 && value.isNotEmpty) {
      verifyOtp();
    }
  }

  void onBackspace(int index) {
    if (index > 0 && otpControllers[index].text.isEmpty) {
      focusNodes[index - 1].requestFocus();
    }
  }

  void verifyOtp() {
    String otp = otpControllers.map((c) => c.text).join();
    
    if (otp.length != 6) {
      Get.snackbar(
        'Error',
        'Please enter complete OTP',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isLoading.value = true;
    // Simulate API call
    Future.delayed(const Duration(seconds: 1), () {
      isLoading.value = false;
      
      // Debug: Print navigation decision
      print('Verifying OTP - Source: ${source.value}, Role: ${role.value}');
      
      // Navigate based on source
      if (source.value == 'signup') {
        // For signup, navigate based on role
        if (role.value == 'job_seeker') {
          print('Navigating to DOCUMENT_UPLOAD (3 fields)');
          // Job seeker goes to document upload with certificate (3 fields)
          Get.offAllNamed(Routes.DOCUMENT_UPLOAD);
        } else {
          print('Navigating to BUSINESS_DOCUMENT_UPLOAD (2 fields)');
          // Business owner goes to document upload without certificate (2 fields)
          Get.offAllNamed(Routes.BUSINESS_DOCUMENT_UPLOAD);
        }
      } else {
        print('Navigating to JOB_SEEKER_HOME');
        // For sign in, navigate to job seeker home
        Get.offAllNamed(Routes.JOB_SEEKER_HOME);
      }
    });
  }

  void resendOtp() {
    if (resendTimer.value == 0) {
      Get.snackbar(
        'OTP Sent',
        'A new OTP has been sent to your phone',
        snackPosition: SnackPosition.BOTTOM,
      );
      startResendTimer();
    }
  }
}
