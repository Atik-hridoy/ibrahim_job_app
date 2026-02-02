import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../routes/app_pages.dart';
import '../controllers/job_seeker_inbox_controller.dart';

class JobSeekerInboxView extends GetView<JobSeekerInboxController> {
  const JobSeekerInboxView({super.key});

  @override
  Widget build(BuildContext context) {
    // Navigate to shared inbox immediately
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Get.offNamed(
        Routes.SHARED_INBOX,
        arguments: {'userRole': 'job_seeker'},
      );
    });

    return const Scaffold(
      backgroundColor: Color(0xFFF9FAFB),
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
