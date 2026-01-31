import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WorkDetailsController extends GetxController {
  final currentTab = 0.obs;
  
  late Map<String, dynamic> workData;

  final workers = <Map<String, dynamic>>[
    {
      'name': 'Sarah Johnson',
      'rating': '4.9',
      'jobsCompleted': '24 Jobs',
      'avatar': 'assets/images/avetor_image.png',
      'status': 'Working Now',
      'statusColor': const Color(0xFF16A34A),
      'statusBg': const Color(0xFFDDFEDB),
      'checkInTime': 'Checked in 1:58 PM',
      'hasCheckInTime': true,
    },
    {
      'name': 'Sarah Johnson',
      'rating': '4.9',
      'jobsCompleted': '24 Jobs',
      'avatar': 'assets/images/avetor_image.png',
      'status': 'Check-in Pending',
      'statusColor': const Color(0xFF8200DB),
      'statusBg': const Color(0xFFF3E8FF),
      'hasCheckInTime': false,
    },
    {
      'name': 'Sarah Johnson',
      'rating': '4.9',
      'jobsCompleted': '24 Jobs',
      'avatar': 'assets/images/avetor_image.png',
      'status': 'Completed',
      'statusColor': const Color(0xFF16A34A),
      'statusBg': const Color(0xFFDDFEDB),
      'checkInTime': 'Checked out 2:58 PM',
      'hasCheckInTime': true,
    },
    {
      'name': 'Sarah Johnson',
      'rating': '4.9',
      'jobsCompleted': '24 Jobs',
      'avatar': 'assets/images/avetor_image.png',
      'status': 'Not Arrived',
      'statusColor': const Color(0xFF101828),
      'statusBg': const Color(0xFFEEEEEE),
      'hasCheckInTime': false,
    },
    {
      'name': 'Sarah Johnson',
      'rating': '4.9',
      'jobsCompleted': '24 Jobs',
      'avatar': 'assets/images/avetor_image.png',
      'status': 'Check in Rejected',
      'statusColor': const Color(0xFFDC2626),
      'statusBg': const Color(0x19DC2626),
      'hasCheckInTime': false,
    },
  ].obs;

  final pendingVerification = <Map<String, dynamic>>[
    {
      'name': 'Michael Chen',
      'rating': '4.7',
      'jobsCompleted': '18 jobs',
      'avatar': 'assets/images/avetor_image.png',
      'checkInTime': 'Checked in 1:58 PM',
    },
    {
      'name': 'Michael Chen',
      'rating': '4.7',
      'jobsCompleted': '18 jobs',
      'avatar': 'assets/images/avetor_image.png',
      'checkInTime': 'Checked in 1:58 PM',
    },
  ].obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      workData = Get.arguments as Map<String, dynamic>;
    } else {
      // Default data
      workData = {
        'title': 'Event Waiter',
        'category': 'Waiter',
        'postedTime': 'Posted 3 hours ago',
        'workersNeeded': '3 workers needed',
        'date': 'Today',
        'time': '2:00 PM - 8:00 PM',
        'payment': '\$120.00',
        'paymentNote': 'Per worker',
        'location': 'Downtown Event Center',
        'address': '456 Downtown Ave, Central District',
        'ratePerWorker': '\$120.00',
        'workersHired': '3 of 3',
        'totalBudget': '\$360.00',
        'description':
            'Looking for professional waitstaff for a wedding reception. Must have experience with formal events and be able to work in a fast-paced environment.',
        'requirements': [
          'Professional appearance',
          'Experience with formal events',
          'Ability to work 6+ hours standing',
          'Customer service skills',
        ],
      };
    }
  }

  void changeTab(int index) {
    currentTab.value = index;
  }

  void onWorkerTap(Map<String, dynamic> worker) {
    Get.snackbar(
      worker['name'],
      'Worker profile coming soon',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void approveWorker(Map<String, dynamic> worker) {
    Get.snackbar(
      'Approved',
      '${worker['name']} has been approved',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF00A63D),
      colorText: Colors.white,
    );
    pendingVerification.remove(worker);
  }

  void rejectWorker(Map<String, dynamic> worker) {
    Get.snackbar(
      'Rejected',
      '${worker['name']} check-in has been rejected',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFFC10007),
      colorText: Colors.white,
    );
    pendingVerification.remove(worker);
  }
}
