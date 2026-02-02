import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/job_seeker_profile_controller.dart';

class LogoutButton extends GetView<JobSeekerProfileController> {
  const LogoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          onPressed: controller.onLogout,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFE7000B),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            elevation: 0,
          ),
          child: const Text(
            'Log Out',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
