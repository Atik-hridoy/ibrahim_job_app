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
                                Get.toNamed(Routes.JOB_SEEKER_NOTIFICATIONS);
                              },
                              onProfileTap: () =>
                                  Get.offNamed(Routes.JOB_SEEKER_PROFILE),
                            ),
                            const SizedBox(height: 20),
                            Obx(() {
                              final balanceAmount = controller.employData.value?.data?.wallet?.totalEarnings ?? 0;
                             return BalanceCard(
                               balance: balanceAmount.toString(),
                                onBalanceTap: () {
                                  Get.toNamed(Routes.JOB_SEEKER_WALLET);
                                },
                              );
                            }
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        left: 23,
                        right: 23,
                        bottom: -66,
                        child: Obx(() {
                          final todayData = controller.employData.value?.data?.today;
                          return StatsRow(
                            todayEarnings: "${todayData?.earning ?? 0}",
                            totalJobsCompleted: "${todayData?.completedJobs ?? 0}",
                            onEarningsTap: () {
                              debugPrint('Earnings tapped');
                            },
                            onJobsCompletedTap: () {
                              debugPrint('Jobs completed tapped');
                            },
                          );
                        }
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
                            debugPrint('Find jobs tapped');
                          },
                          onSearchTap: () {
                            debugPrint('Search tapped');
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
                            debugPrint('Category tapped: $category');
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
                                debugPrint('See all tapped');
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
                        // JobCard(
                        //   title: 'Event Waiter',
                        //   company: 'Grand Hotel',
                        //   price: '\$60',
                        //   time: '6:00 PM - 10:00 PM',
                        //   onTap: () {
                        //     debugPrint('Job card 1 tapped');
                        //   },
                        // ),
                        // const SizedBox(height: 12),
                        // JobCard(
                        //   title: 'Event Waiter',
                        //   company: 'Grand Hotel',
                        //   price: '\$60',
                        //   time: '6:00 PM - 10:00 PM',
                        //   onTap: () {
                        //     debugPrint('Job card 2 tapped');
                        //   },
                        // ),
                        Obx(() {
                          if (controller.isLoading.value) {
                            return const Center(child: CircularProgressIndicator());
                          }
                          final jobs = controller.todayJobsList.value?.data?.data ?? [];
                          if (jobs.isEmpty) {
                            return const Center(child: Text("No jobs available for today"));
                          }
                          return ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: jobs.length,
                            itemBuilder: (context, index) {
                              final job = jobs[index];
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: JobCard(
                                  title: job.title ?? 'No Title',
                                  company: job.category ?? 'N/A',
                                  price: '\$${job.budget ?? 0}',
                                  time: '${job.schedule?.startTime ?? ""} - ${job.schedule?.endTime ?? ""}',
                                  onTap: () {
                                    // Get.toNamed(Routes.JOB_DETAILS, arguments: job.sId);
                                  },
                                ),
                              );
                            },
                          );
                        }),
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
                debugPrint('Home tapped');
              },
              onBrowseJobsTap: () {
                Get.offNamed(Routes.JOB_SEEKER_BROWSE_JOBS);
              },
              onMyJobsTap: () {
                Get.offNamed(Routes.JOB_SEEKER_MY_JOBS);
              },
              onInboxTap: () {
                Get.offNamed(
                  Routes.SHARED_INBOX,
                  arguments: {'userRole': 'job_seeker'},
                );
              },
              onProfileTap: () => Get.offNamed(Routes.JOB_SEEKER_PROFILE),
            ),
          ),
        ],
      ),
    );
  }
}
