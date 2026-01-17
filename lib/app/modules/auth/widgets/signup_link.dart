import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class SignupLink extends GetView<AuthController> {
  const SignupLink({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: controller.goToSignUp,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Don't have an account? ",
            style: TextStyle(
              color: Color(0xFF4A5565),
              fontSize: 14,
              fontFamily: 'Arial',
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            'Sign up here',
            style: TextStyle(
              color: Color(0xFF56B1F1),
              fontSize: 14,
              fontFamily: 'Arial',
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
