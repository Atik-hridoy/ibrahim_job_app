import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../controllers/otp_controller.dart';
import '../widgets/otp_input_field.dart';
import '../../../core/utils/assets.dart';
import '../../../localization/translation_keys.dart';

class OtpView extends GetView<OtpController> {
  const OtpView({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        color: Colors.white,
        child: Stack(
          children: [
            // Back button
            Positioned(
              left: 24,
              top: 70,
              child: GestureDetector(
                onTap: () => Get.back(),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: ShapeDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(41073000),
                    ),
                  ),
                  child: Icon(
                    Icons.arrow_back,
                    color: Colors.black,
                    size: 20,
                  ),
                ),
              ),
            ),
            // Main content
            Positioned(
              left: 25,
              right: 25,
              top: 265.52,
              child: Column(
                children: [
                  // Logo
                  Container(
                    width: 64,
                    height: 64,
                    decoration: ShapeDecoration(
                      color: Color(0xFF3164E6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        Assets.logo,
                        width: 64,
                        height: 64,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.lock_outline,
                            color: Colors.white,
                            size: 32,
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Title
                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      TranslationKeys.verifyOtp.tr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF3164E6),
                        fontSize: 30,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Subtitle
                  SizedBox(
                    width: 339,
                    child: Text(
                      'enter_6_digit_code_sent_to_phone'.tr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF697282),
                        fontSize: 16,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  // OTP Input Fields
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      6,
                      (index) => Padding(
                        padding: EdgeInsets.only(
                          right: index < 5 ? 11.99 : 0,
                        ),
                        child: OtpInputField(
                          controller: controller.otpControllers[index],
                          focusNode: controller.focusNodes[index],
                          onChanged: (value) =>
                              controller.onOtpChanged(index, value),
                          onBackspace: () => controller.onBackspace(index),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Resend OTP
                  Obx(
                    () => GestureDetector(
                      onTap: controller.resendOtp,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'resend_otp_in'.tr,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xFF4A5565),
                              fontSize: 14,
                              fontFamily: 'Arial',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            '${controller.resendTimer.value}s',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xFF56B1F1),
                              fontSize: 14,
                              fontFamily: 'Arial',
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
