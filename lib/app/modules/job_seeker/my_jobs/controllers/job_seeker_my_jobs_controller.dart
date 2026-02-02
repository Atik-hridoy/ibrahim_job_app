import 'package:flutter/material.dart';
import 'package:get/get.dart';

class JobSeekerMyJobsController extends GetxController {
  final selectedTab = 0.obs;
  
  final upcomingJobs = <Map<String, dynamic>>[
    {
      'title': 'Waitstaff for Wedding',
      'price': '\$200',
      'date': 'Jan 14, 2026',
      'time': '09:00 - 13:00',
      'distance': '3.5 km away',
      'status': 'Upcoming',
      'statusColor': const Color(0xFF3164E6),
      'statusBg': const Color(0xFFEFF6FF),
      'isHighlighted': false,
    },
    {
      'title': 'Waitstaff for Wedding',
      'price': '\$200',
      'date': 'Jan 14, 2026',
      'time': '09:00 - 13:00',
      'distance': '3.5 km away',
      'status': 'Ready to Start',
      'statusColor': const Color(0xFFCA3500),
      'statusBg': const Color(0xFFFFEDD4),
      'isHighlighted': true,
    },
    {
      'title': 'Waitstaff for Wedding',
      'price': '\$200',
      'date': 'Jan 14, 2026',
      'time': '09:00 - 13:00',
      'distance': '3.5 km away',
      'status': 'Upcoming',
      'statusColor': const Color(0xFF3164E6),
      'statusBg': const Color(0xFFEFF6FF),
      'isHighlighted': false,
    },
    {
      'title': 'Waitstaff for Wedding',
      'price': '\$200',
      'date': 'Jan 14, 2026',
      'time': '09:00 - 13:00',
      'distance': '3.5 km away',
      'status': 'Upcoming',
      'statusColor': const Color(0xFF3164E6),
      'statusBg': const Color(0xFFEFF6FF),
      'isHighlighted': false,
    },
  ].obs;

  final activeJobs = <Map<String, dynamic>>[
    {
      'title': 'Waitstaff for Wedding',
      'price': '\$200',
      'date': 'Jan 14, 2026',
      'time': '09:00 - 13:00',
      'distance': '3.5 km away',
      'status': 'In Progress',
      'statusColor': const Color(0xFF10B981),
      'statusBg': const Color(0xFFD1FAE5),
      'isHighlighted': true,
    },
    {
      'title': 'Event Server',
      'price': '\$150',
      'date': 'Jan 14, 2026',
      'time': '14:00 - 18:00',
      'distance': '2.1 km away',
      'status': 'In Progress',
      'statusColor': const Color(0xFF10B981),
      'statusBg': const Color(0xFFD1FAE5),
      'isHighlighted': true,
    },
  ].obs;
  final completedJobs = <Map<String, dynamic>>[].obs;

  void changeTab(int index) {
    selectedTab.value = index;
  }

  List<Map<String, dynamic>> get currentJobs {
    switch (selectedTab.value) {
      case 0:
        return upcomingJobs;
      case 1:
        return activeJobs;
      case 2:
        return completedJobs;
      default:
        return upcomingJobs;
    }
  }
}
