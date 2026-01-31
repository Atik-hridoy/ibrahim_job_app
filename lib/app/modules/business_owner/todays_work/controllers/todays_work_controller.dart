import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../routes/app_pages.dart';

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
    Get.toNamed(
      Routes.BUSINESS_OWNER_WORK_DETAILS,
      arguments: {
        'title': work['title'],
        'category': work['title'],
        'postedTime': 'Posted 3 hours ago',
        'workersNeeded': work['workers'],
        'date': 'Today',
        'time': work['time'],
        'payment': '\$120.00',
        'paymentNote': 'Per worker',
        'location': 'Downtown Event Center',
        'address': '456 Downtown Ave, Central District',
        'ratePerWorker': '\$120.00',
        'workersHired': work['workers'],
        'totalBudget': '\$360.00',
        'description':
            'Looking for professional waitstaff for a wedding reception. Must have experience with formal events and be able to work in a fast-paced environment.',
        'requirements': [
          'Professional appearance',
          'Experience with formal events',
          'Ability to work 6+ hours standing',
          'Customer service skills',
        ],
      },
    );
  }
}
