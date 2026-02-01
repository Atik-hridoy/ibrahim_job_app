import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../routes/app_pages.dart';
import '../../home/widgets/bottom_navigation.dart';
import '../controllers/job_seeker_my_jobs_controller.dart';

class JobSeekerMyJobsView extends GetView<JobSeekerMyJobsController> {
  const JobSeekerMyJobsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Stack(
        children: [
          const Center(
            child: Text(
              'My Jobs',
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
              currentIndex: 2,
              onHomeTap: () => Get.offNamed(Routes.JOB_SEEKER_HOME),
              onBrowseJobsTap: () => Get.offNamed(Routes.JOB_SEEKER_BROWSE_JOBS),
              onMyJobsTap: () {},
              onInboxTap: () => Get.offNamed(Routes.JOB_SEEKER_INBOX),
              onProfileTap: () => Get.offNamed(Routes.JOB_SEEKER_PROFILE),
            ),
          ),
        ],
      ),
    );
  }
}
