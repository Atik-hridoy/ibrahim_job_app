import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_app_by_ibrahim/app/routes/app_pages.dart';

class JobDetailsController extends GetxController {
  late Map<String, dynamic> jobData;
  final showUpdateBanner = false.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      jobData = Get.arguments as Map<String, dynamic>;
    } else {
      // Default data
      jobData = {
        'title': 'Event Waiter',
        'category': 'Waiter',
        'postedTime': 'Posted 3 hours ago',
        'workersNeeded': '3 workers needed',
        'date': 'Today',
        'time': '2:00 PM - 8:00 PM',
        'budget': '\$120.00',
        'budgetNote': 'Per worker',
        'location': 'Downtown Event Center',
        'address': '456 Downtown Ave, Central District',
        'totalBudget': '\$360.00',
        'workersCount': '3',
        'ratePerWorker': '\$120.00',
        'description':
            'Looking for professional waitstaff for a wedding reception. Must have experience with formal events and be able to work in a fast-paced environment.',
        'requirements': [
          'Professional appearance',
          'Experience with formal events',
          'Ability to work 6+ hours standing',
          'Customer service skills',
        ],
        'assignedWorkers': 5,
      };
    }
  }

  void viewAssignedWorkers() {
    Get.toNamed(Routes.BUSINESS_OWNER_ASSIGNED_WORKERS);
  }

  void editJob() async {
    final result = await Get.toNamed(
      Routes.BUSINESS_OWNER_POST_JOB,
      arguments: {'isEdit': true, 'jobData': jobData},
    );
    
    if (result != null && result['updated'] == true) {
      showUpdateBanner.value = true;
      // Hide banner after 3 seconds
      Future.delayed(const Duration(seconds: 3), () {
        showUpdateBanner.value = false;
      });
    }
  }

  void deleteJob() {
    Get.defaultDialog(
      title: 'Delete Job',
      middleText: 'Are you sure you want to delete this job?',
      textConfirm: 'Delete',
      textCancel: 'Cancel',
      confirmTextColor: Colors.white,
      buttonColor: const Color(0xFFDC2626),
      onConfirm: () {
        Get.back();
        Get.back();
        Get.snackbar(
          'Deleted',
          'Job has been deleted',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFFDC2626),
          colorText: Colors.white,
        );
      },
    );
  }
}
