import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_app_by_ibrahim/app/modules/job_seeker/my_jobs/controllers/job_seeker_my_jobs_controller.dart';
import '../../../../routes/app_pages.dart';


class AttendanceController extends GetxController {
  final distance = '2.5 km away'.obs;
  final locationName = 'City Mall'.obs;
  final address = '221 Mall Street, Central District'.obs;
  final isNearLocation = true.obs; // Demo: always available
  final isCheckedIn = false.obs;
  
  // Timer variables
  final workDuration = 0.obs; // in seconds
  Timer? _timer;
  
  // Job data from arguments
  late String jobTitle;
  late String price;
  late String date;
  late String time;
  late String jobDistance;

  @override
  void onInit() {
    super.onInit();
    // Get job data from arguments
    final args = Get.arguments as Map<String, dynamic>?;
    jobTitle = args?['jobTitle'] ?? 'Job';
    price = args?['price'] ?? '\$0';
    date = args?['date'] ?? '';
    time = args?['time'] ?? '';
    jobDistance = args?['distance'] ?? '';
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  String get formattedTime {
    final hours = (workDuration.value ~/ 3600).toString().padLeft(2, '0');
    final minutes = ((workDuration.value % 3600) ~/ 60).toString().padLeft(2, '0');
    final seconds = (workDuration.value % 60).toString().padLeft(2, '0');
    return '$hours:$minutes:$seconds';
  }

  void checkIn() {
    isCheckedIn.value = true;
    workDuration.value = 0;
    
    // Start timer
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      workDuration.value++;
    });
    
    // Move job from upcoming to active
    try {
      final myJobsController = Get.find<JobSeekerMyJobsController>();
      
      // Find the job in upcoming list
      final jobIndex = myJobsController.upcomingJobs.indexWhere(
        (job) => job['title'] == jobTitle && job['status'] == 'Ready to Start',
      );
      
      if (jobIndex != -1) {
        // Remove from upcoming
        final job = myJobsController.upcomingJobs.removeAt(jobIndex);
        
        // Update status and add to active
        job['status'] = 'In Progress';
        job['statusColor'] = const Color(0xFF10B981);
        job['statusBg'] = const Color(0xFFD1FAE5);
        myJobsController.activeJobs.insert(0, job);
        
        // Switch to active tab
        myJobsController.changeTab(1);
      }
    } catch (e) {
      print('Error moving job to active: $e');
    }
    
    Get.snackbar(
      'Success',
      'Successfully checked in!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void checkOut() {
    _timer?.cancel();
    Get.defaultDialog(
      title: 'Check Out',
      middleText: 'Are you sure you want to check out?\nWork duration: $formattedTime',
      textConfirm: 'Yes, Check Out',
      textCancel: 'Cancel',
      confirmTextColor: const Color(0xFFFFFFFF),
      onConfirm: () {
        Get.back(); // Close dialog
        // Navigate to completion page
        Get.offNamed(
          Routes.JOB_SEEKER_JOB_COMPLETION,
          arguments: {
            'workDuration': formattedTime,
            'payment': price,
          },
        );
      },
    );
  }

  void goBackToActiveTab() {
    try {
      final myJobsController = Get.find<JobSeekerMyJobsController>();
      myJobsController.changeTab(1); // Switch to active tab
      Get.back(); // Go back to my jobs page
    } catch (e) {
      print('Error navigating to active tab: $e');
      Get.back(); // Fallback to normal back
    }
  }
}
