import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../widgets/auth_header.dart';
import '../widgets/phone_input.dart';
import '../widgets/continue_button.dart';
import '../widgets/signup_link.dart';
import '../../../localization/translation_keys.dart';

class AuthView extends GetView<AuthController> {
  const AuthView({super.key});

  @override
  Widget build(BuildContext context) {
    // Set status bar to white background with dark icons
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
            // Main content
            Positioned(
              left: 25,
              right: 25,
              top: 280,
              child: Column(
                children: [
                  const AuthHeader(),
                  const SizedBox(height: 32),
                  PhoneInput(),
                  const SizedBox(height: 17),
                  ContinueButton(),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () {
                      Get.toNamed('/job-seeker-home');
                    },
                    child: Text(
                      TranslationKeys.jobSeeker.tr,
                      style: TextStyle(
                        color: Color(0xFF3164E6),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Sign up link
            Positioned(
              left: 0,
              right: 0,
              bottom: 80,
              child: Center(
                child: SignupLink(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
