import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../routes/app_pages.dart';
import '../../home/widgets/bottom_navigation.dart';
import '../controllers/job_seeker_profile_controller.dart';
import '../widgets/profile_header.dart';
import '../widgets/first_settings_card.dart';
import '../widgets/second_settings_card.dart';
import '../widgets/logout_button.dart';

class JobSeekerProfileView extends GetView<JobSeekerProfileController> {
  const JobSeekerProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                const ProfileHeader(),
                const SizedBox(height: 24),
                const FirstSettingsCard(),
                const SizedBox(height: 16),
                const SecondSettingsCard(),
                const SizedBox(height: 24),
                const LogoutButton(),
                const SizedBox(height: 104), // Space for bottom nav
              ],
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
              onInboxTap: () => Get.toNamed(
                Routes.SHARED_INBOX,
                arguments: {'userRole': 'job_seeker'},
              ),
              onProfileTap: () {},
            ),
          ),
        ],
      ),
    );
  }
}
