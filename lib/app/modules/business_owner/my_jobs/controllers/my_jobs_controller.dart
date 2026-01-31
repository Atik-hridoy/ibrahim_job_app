import 'dart:ui';

import 'package:get/get.dart';
import 'package:job_app_by_ibrahim/app/routes/app_pages.dart';

class MyJobsController extends GetxController {
  final currentFilter = 0.obs;

  final jobs = <Map<String, dynamic>>[
    {
      'title': 'Waitstaff for Wedding',
      'status': 'Active',
      'statusColor': const Color(0xFFC2410C),
      'statusBg': const Color(0xFFFFF7ED),
      'totalPayment': '\$1000',
      'date': 'Jan 14, 2026',
      'time': '09:00 - 13:00',
      'workers': '1 of 15 workers',
      // Additional fields for job details
      'category': 'Waiter',
      'postedTime': 'Posted 3 hours ago',
      'workersNeeded': '15 workers needed',
      'budget': '\$66.67',
      'budgetNote': 'Per worker',
      'location': 'Downtown Event Center',
      'address': '456 Downtown Ave, Central District',
      'totalBudget': '\$1000.00',
      'workersCount': '15',
      'ratePerWorker': '\$66.67',
      'description':
          'Looking for professional waitstaff for a wedding reception. Must have experience with formal events and be able to work in a fast-paced environment.',
      'requirements': [
        'Professional appearance',
        'Experience with formal events',
        'Ability to work 6+ hours standing',
        'Customer service skills',
      ],
      'assignedWorkers': 1,
    },
    {
      'title': 'Waitstaff for Wedding',
      'status': 'Active',
      'statusColor': const Color(0xFFC2410C),
      'statusBg': const Color(0xFFFFF7ED),
      'totalPayment': '\$1000',
      'date': 'Jan 14, 2026',
      'time': '09:00 - 13:00',
      'workers': '1 of 1 workers',
      // Additional fields for job details
      'category': 'Waiter',
      'postedTime': 'Posted 5 hours ago',
      'workersNeeded': '1 worker needed',
      'budget': '\$1000.00',
      'budgetNote': 'Per worker',
      'location': 'Downtown Event Center',
      'address': '456 Downtown Ave, Central District',
      'totalBudget': '\$1000.00',
      'workersCount': '1',
      'ratePerWorker': '\$1000.00',
      'description':
          'Looking for professional waitstaff for a wedding reception. Must have experience with formal events and be able to work in a fast-paced environment.',
      'requirements': [
        'Professional appearance',
        'Experience with formal events',
        'Ability to work 6+ hours standing',
        'Customer service skills',
      ],
      'assignedWorkers': 1,
    },
    {
      'title': 'Waitstaff for Wedding',
      'status': 'Completed',
      'statusColor': const Color(0xFF008235),
      'statusBg': const Color(0xFFDCFCE7),
      'totalPayment': '\$1000',
      'date': 'Jan 14, 2026',
      'time': '09:00 - 13:00',
      'workers': '1 of 1 workers',
      // Additional fields for job details
      'category': 'Waiter',
      'postedTime': 'Posted 2 days ago',
      'workersNeeded': '1 worker needed',
      'budget': '\$1000.00',
      'budgetNote': 'Per worker',
      'location': 'Downtown Event Center',
      'address': '456 Downtown Ave, Central District',
      'totalBudget': '\$1000.00',
      'workersCount': '1',
      'ratePerWorker': '\$1000.00',
      'description':
          'Looking for professional waitstaff for a wedding reception. Must have experience with formal events and be able to work in a fast-paced environment.',
      'requirements': [
        'Professional appearance',
        'Experience with formal events',
        'Ability to work 6+ hours standing',
        'Customer service skills',
      ],
      'assignedWorkers': 1,
    },
    {
      'title': 'Waitstaff for Wedding',
      'status': 'Completed',
      'statusColor': const Color(0xFF008235),
      'statusBg': const Color(0xFFDCFCE7),
      'totalPayment': '\$1000',
      'date': 'Jan 14, 2026',
      'time': '09:00 - 13:00',
      'workers': '1 of 1 workers',
      // Additional fields for job details
      'category': 'Waiter',
      'postedTime': 'Posted 3 days ago',
      'workersNeeded': '1 worker needed',
      'budget': '\$1000.00',
      'budgetNote': 'Per worker',
      'location': 'Downtown Event Center',
      'address': '456 Downtown Ave, Central District',
      'totalBudget': '\$1000.00',
      'workersCount': '1',
      'ratePerWorker': '\$1000.00',
      'description':
          'Looking for professional waitstaff for a wedding reception. Must have experience with formal events and be able to work in a fast-paced environment.',
      'requirements': [
        'Professional appearance',
        'Experience with formal events',
        'Ability to work 6+ hours standing',
        'Customer service skills',
      ],
      'assignedWorkers': 1,
    },
  ].obs;

  void changeFilter(int index) {
    currentFilter.value = index;
  }

  List<Map<String, dynamic>> get filteredJobs {
    if (currentFilter.value == 0) {
      return jobs;
    } else if (currentFilter.value == 1) {
      return jobs.where((job) => job['status'] == 'Active').toList();
    } else {
      return jobs.where((job) => job['status'] == 'Completed').toList();
    }
  }

  void viewJobDetails(Map<String, dynamic> job) {
    Get.toNamed(Routes.BUSINESS_OWNER_JOB_DETAILS, arguments: job);
  }
}
