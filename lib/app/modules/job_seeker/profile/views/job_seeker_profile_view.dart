import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../routes/app_pages.dart';
import '../../home/widgets/bottom_navigation.dart';
import '../controllers/job_seeker_profile_controller.dart';

class JobSeekerProfileView extends GetView<JobSeekerProfileController> {
  const JobSeekerProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Stack(
        children: [
          const Center(
            child: Text(
              'Profile',
              style: TextStyle(
                color: Color(0xFF101727),
                fontSize: 18,
                fontFamily: 'Arial',
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: BottomNavigation(
              currentIndex: 4,
              onHomeTap: () => Get.offNamed(Routes.JOB_SEEKER_HOME),
              onBrowseJobsTap: () => Get.offNamed(Routes.JOB_SEEKER_BROWSE_JOBS),
              onMyJobsTap: () => Get.offNamed(Routes.JOB_SEEKER_MY_JOBS),
              onInboxTap: () => Get.offNamed(Routes.JOB_SEEKER_INBOX),
              onProfileTap: () {},
            ),
          ),
        ],
      ),
    );
  }
}
