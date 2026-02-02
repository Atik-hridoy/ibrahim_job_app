import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../routes/app_pages.dart';
import '../../home/widgets/bottom_navigation.dart';
import '../controllers/job_seeker_my_jobs_controller.dart';
import '../widgets/my_jobs_header.dart';
import '../widgets/job_tabs.dart';
import '../widgets/job_card.dart';

class JobSeekerMyJobsView extends GetView<JobSeekerMyJobsController> {
  const JobSeekerMyJobsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Stack(
        children: [
          Column(
            children: [
              const MyJobsHeader(),
              const SizedBox(height: 20),
              const JobTabs(),
              const SizedBox(height: 26),
              Expanded(
                child: Obx(
                  () => ListView.separated(
                    padding: const EdgeInsets.fromLTRB(19, 0, 19, 104),
                    itemCount: controller.currentJobs.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final job = controller.currentJobs[index];
                      return JobCard(
                        title: job['title'],
                        price: job['price'],
                        date: job['date'],
                        time: job['time'],
                        distance: job['distance'],
                        status: job['status'],
                        statusColor: job['statusColor'],
                        statusBg: job['statusBg'],
                        isHighlighted: job['isHighlighted'],
                        onTap: () {
                          Get.toNamed(
                            Routes.JOB_SEEKER_MY_JOB_DETAILS,
                            arguments: {
                              'status': job['status'],
                              'isReadyToStart': job['status'] == 'Ready to Start',
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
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
              onInboxTap: () => Get.toNamed(
                Routes.SHARED_INBOX,
                arguments: {'userRole': 'job_seeker'},
              ),
              onProfileTap: () => Get.offNamed(Routes.JOB_SEEKER_PROFILE),
            ),
          ),
        ],
      ),
    );
  }
}
