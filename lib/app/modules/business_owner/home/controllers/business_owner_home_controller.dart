import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../routes/app_pages.dart';

class BusinessOwnerHomeController extends GetxController {
  final userName = 'Business Owner'.obs;
  final location = 'New York, NY'.obs;
  final notificationCount = 3.obs;
  final activeJobs = 3.obs;
  final totalSpent = 2450.0.obs;
  final rating = 4.7.obs;

  final todaysWork = <Map<String, dynamic>>[
    {
      'title': 'Event Waiter',
      'time': '2:00 PM - 8:00 PM',
      'workers': '1 of 1 workers',
      'status': 'Starts 15 min',
      'statusColor': const Color(0xFFCA3500),
      'statusBg': const Color(0xFFFFEDD4),
    },
    {
      'title': 'Security Guard',
      'time': '2:00 PM - 8:00 PM',
      'workers': '1 of 1 workers',
      'status': 'Starts 45 min',
      'statusColor': const Color(0xFFCA3500),
      'statusBg': const Color(0xFFFFEDD4),
    },
  ].obs;

  final recentActivities = <Map<String, dynamic>>[
    {
      'title': 'Jennifer Lee disputed hours - Nurse job',
      'time': '1h ago',
      'iconBg': const Color(0xFFFFE2E2),
      'hasNotification': true,
    },
    {
      'title': 'Emma Rodriguez accepted your Event Waiter job',
      'time': '2h ago',
      'iconBg': const Color(0xFFDCFCE7),
      'hasNotification': false,
    },
    {
      'title': 'Cook Assistant job completed - Confirm payment',
      'time': '5h ago',
      'iconBg': const Color(0xFFDBEAFE),
      'hasNotification': false,
    },
  ].obs;

  void onNotificationTap() {
    Get.snackbar(
      'Notifications',
      'You have ${notificationCount.value} new notifications',
      snackPosition: SnackPosition.TOP,
    );
  }

  void onPostNewJob() {
    Get.toNamed(Routes.BUSINESS_OWNER_POST_JOB);
  }

  void onViewAllWork() {
    Get.toNamed(Routes.BUSINESS_OWNER_TODAYS_WORK);
  }

  void onMyJobPosts() {
    Get.snackbar(
      'My Job Posts',
      'Manage postings feature coming soon',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void onMyWorkers() {
    Get.snackbar(
      'My Workers',
      'View all workers feature coming soon',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
