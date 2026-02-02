import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_app_by_ibrahim/app/routes/app_pages.dart';

class JobSeekerMyJobDetailsController extends GetxController {
  // Job information
  late String status;
  late bool isReadyToStart;
  late bool isActive; // New: to check if job is in progress
  
  final String jobTitle = 'Waitstaff for Wedding';
  final String category = 'WAITER';
  final String price = '\$120';
  final String date = 'Jan 15, 2026';
  final String duration = '6 hrs';
  final String time = '2:00 PM - 8:00 PM';

  // Location information
  final String location = 'Downtown Event Center';
  final String address = '456 Downtown Ave, Central District';
  final String distance = '3.2 km';

  // Job description
  final String description =
      'Looking for professional waitstaff for a wedding reception. Must have experience with formal events and be able to work in a fast-paced environment.';

  // Requirements
  final List<String> requirements = [
    'Professional appearance',
    'Experience with formal events',
    'Ability to work 6+ hours standing',
    'Customer service skills',
  ];

  // Contact information
  final String contactName = 'Sarah Johnson';
  final String contactRating = '4.8';
  final String contactHireRate = '82%';

  @override
  void onInit() {
    super.onInit();
    // Get arguments from navigation
    final args = Get.arguments as Map<String, dynamic>?;
    status = args?['status'] ?? 'Upcoming';
    isReadyToStart = args?['isReadyToStart'] ?? false;
    isActive = status == 'In Progress';
  }

  void onGetDirections() {
    Get.toNamed(
      Routes.JOB_SEEKER_MAP_VIEW,
      arguments: {
        'jobTitle': jobTitle,
        'location': location,
        'address': address,
      },
    );
  }

  void onCheckIn() {
    Get.toNamed(
      Routes.JOB_SEEKER_ATTENDANCE,
      arguments: {
        'jobTitle': jobTitle,
        'price': price,
        'date': date,
        'time': time,
        'distance': distance,
      },
    );
  }

  void onCheckOut() {
    Get.toNamed(
      Routes.JOB_SEEKER_ATTENDANCE,
      arguments: {
        'jobTitle': jobTitle,
        'price': price,
        'date': date,
        'time': time,
        'distance': distance,
      },
    );
  }

  void onSendMessage() {
    Get.toNamed(
      Routes.SHARED_CHAT,
      arguments: {
        'contactName': contactName,
        'contactImage': 'https://via.placeholder.com/150',
        'userRole': 'job_seeker',
      },
    );
  }

  void onCancelJob() {
    Get.defaultDialog(
      title: 'Cancel Job',
      middleText: 'Are you sure you want to cancel this job?',
      textConfirm: 'Yes, Cancel',
      textCancel: 'No',
      confirmTextColor: const Color(0xFFFFFFFF),
      onConfirm: () {
        Get.back();
        Get.snackbar('Cancelled', 'Job has been cancelled');
      },
    );
  }
}
