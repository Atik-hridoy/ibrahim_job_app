import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../controllers/business_owner_home_controller.dart';
import '../widgets/stats_row.dart';
import '../widgets/post_job_button.dart';
import '../widgets/todays_work_section.dart';
import '../widgets/quick_links_section.dart';
import '../widgets/recent_activity_section.dart';

class BusinessOwnerHomeView extends GetView<BusinessOwnerHomeController> {
  const BusinessOwnerHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Column(
        children: [
          // Blue Header with Stats
          Container(
            decoration: const ShapeDecoration(
              color: Color(0xFF3164E6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  // Header Section
                  Padding(
                    padding: const EdgeInsets.fromLTRB(23, 16, 23, 16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                            image: const DecorationImage(
                              image: AssetImage('assets/images/avetor_image.png'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                'Welcome Back',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(Icons.location_on, color: Color(0xFFF1F1F1), size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    controller.location.value,
                                    style: const TextStyle(
                                      color: Color(0xFFF1F1F1),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: const BoxDecoration(
                                color: Color(0xFF4674E8),
                                shape: BoxShape.circle,
                              ),
                              child: IconButton(
                                icon: const Icon(Icons.notifications_outlined, color: Colors.white, size: 24),
                                onPressed: controller.onNotificationTap,
                                padding: EdgeInsets.zero,
                              ),
                            ),
                            if (controller.notificationCount.value > 0)
                              Positioned(
                                right: -4,
                                top: -4,
                                child: Container(
                                  width: 20,
                                  height: 20,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFFB2C36),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      '${controller.notificationCount.value}',
                                      style: const TextStyle(color: Colors.white, fontSize: 12),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Stats Row
                  Padding(
                    padding: const EdgeInsets.fromLTRB(23, 0, 23, 20),
                    child: StatsRow(
                      activeJobs: controller.activeJobs.value,
                      totalSpent: controller.totalSpent.value,
                      rating: controller.rating.value,
                      onRatingTap: controller.onRatingTap,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Scrollable Content
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  // Post New Job Button
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 47),
                    child: PostJobButton(onTap: controller.onPostNewJob),
                  ),
                  const SizedBox(height: 20),
                  // Today's Work Section
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: TodaysWorkSection(
                      workList: controller.todaysWork,
                      onViewAll: controller.onViewAllWork,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Quick Links
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: QuickLinksSection(
                      onMyJobPosts: controller.onMyJobPosts,
                      onMyWorkers: controller.onMyWorkers,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Recent Activity
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: RecentActivitySection(activities: controller.recentActivities),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
