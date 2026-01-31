import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TodaysWorkController extends GetxController {
  final workList = <Map<String, dynamic>>[
    {
      'title': 'Event Waiter',
      'time': '2:00 PM - 8:00 PM',
      'workers': '1 of 1 workers',
      'status': 'Starts 30 min',
      'statusColor': const Color(0xFFCA3500),
      'statusBg': const Color(0xFFFFEDD4),
      'icon': Icons.restaurant,
      'iconBg': const Color(0xFF3164E6),
    },
    {
      'title': 'Security Guard',
      'time': '2:00 PM - 8:00 PM',
      'workers': '1 of 1 workers',
      'status': 'Starts 30 min',
      'statusColor': const Color(0xFFCA3500),
      'statusBg': const Color(0xFFFFEDD4),
      'icon': Icons.shield_outlined,
      'iconBg': const Color(0xFF3164E6),
    },
  ].obs;

  void onWorkItemTap(Map<String, dynamic> work) {
    Get.snackbar(
      work['title'],
      'Work details coming soon',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
