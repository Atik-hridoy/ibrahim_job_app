import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../routes/app_pages.dart';
import '../controllers/job_seeker_home_controller.dart';
import '../widgets/welcome_header.dart';
import '../widgets/balance_card.dart';
import '../widgets/stats_row.dart';
import '../widgets/find_jobs_section.dart';
import '../widgets/category_grid.dart';
import '../widgets/job_card.dart';
import '../widgets/bottom_navigation.dart';

class JobSeekerHomeView extends GetView<JobSeekerHomeController> {
  const JobSeekerHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Stack(
        children: [
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 104),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header + overlapping stats (scrolls together)
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: double.infinity,
                        height: 333,
                        padding: const EdgeInsets.only(top: 48, left: 24, right: 24),
                        decoration: const BoxDecoration(
                          color: Color(0xFF3164E6),
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(24),
                            bottomRight: Radius.circular(24),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            WelcomeHeader(
                              onNotificationTap: () {
                                print('Notification tapped');
                              },
                              onProfileTap: () {
                                print('Profile tapped');
                              },
                            ),
                            const SizedBox(height: 20),
                            BalanceCard(
                              onBalanceTap: () {
                                Get.toNamed(Routes.JOB_SEEKER_WALLET);
                              },
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        left: 23,
                        right: 23,
                        bottom: -66,
                        child: StatsRow(
                          onEarningsTap: () {
                            print('Earnings tapped');
                          },
                          onJobsCompletedTap: () {
                            print('Jobs completed tapped');
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 86),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 23),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FindJobsSection(
                          onFindJobsTap: () {
                            print('Find jobs tapped');
                          },
                          onSearchTap: () {
                            print('Search tapped');
                          },
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'Categories',
                          style: TextStyle(
                            color: Color(0xFF101727),
                            fontSize: 18,
                            fontFamily: 'Arial',
                            fontWeight: FontWeight.w700,
                            height: 1.50,
                          ),
                        ),
                        const SizedBox(height: 16),
                        CategoryGrid(
                          onCategoryTap: (category) {
                            print('Category tapped: $category');
                          },
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Today's Work",
                              style: TextStyle(
                                color: Color(0xFF101727),
                                fontSize: 18,
                                fontFamily: 'Arial',
                                fontWeight: FontWeight.w700,
                                height: 1.50,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                print('See all tapped');
                              },
                              child: const Text(
                                'See All',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFF3164E6),
                                  fontSize: 14,
                                  fontFamily: 'Arial',
                                  fontWeight: FontWeight.w400,
                                  height: 1.50,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        JobCard(
                          title: 'Event Waiter',
                          company: 'Grand Hotel',
                          price: '\$60',
                          time: '6:00 PM - 10:00 PM',
                          onTap: () {
                            print('Job card 1 tapped');
                          },
                        ),
                        const SizedBox(height: 12),
                        JobCard(
                          title: 'Event Waiter',
                          company: 'Grand Hotel',
                          price: '\$60',
                          time: '6:00 PM - 10:00 PM',
                          onTap: () {
                            print('Job card 2 tapped');
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Bottom Navigation
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: BottomNavigation(
              currentIndex: 0,
              onHomeTap: () {
                // Handle home tap
                print('Home tapped');
              },
              onBrowseJobsTap: () {
                Get.offNamed(Routes.JOB_SEEKER_BROWSE_JOBS);
              },
              onMyJobsTap: () {
                // Handle my jobs tap
                print('My jobs tapped');
              },
              onInboxTap: () {
                // Handle inbox tap
                print('Inbox tapped');
              },
              onProfileTap: () {
                // Handle profile tap
                print('Profile tapped');
              },
            ),
          ),
        ],
      ),
    );
  }
}
