import 'package:get/get.dart';

class AssignedWorkersController extends GetxController {
  final assignedCount = 3.obs;
  final totalNeeded = 5.obs;

  final workers = <Map<String, dynamic>>[
    {
      'name': 'Sarah Johnson',
      'rating': '4.9',
      'jobsCompleted': '24 Jobs',
      'avatar': 'assets/images/avetor_image.png',
    },
    {
      'name': 'Sarah Johnson',
      'rating': '4.9',
      'jobsCompleted': '24 Jobs',
      'avatar': 'assets/images/avetor_image.png',
    },
    {
      'name': 'Sarah Johnson',
      'rating': '4.9',
      'jobsCompleted': '24 Jobs',
      'avatar': 'assets/images/avetor_image.png',
    },
  ].obs;

  void onWorkerTap(Map<String, dynamic> worker) {
    Get.snackbar(
      worker['name'],
      'Worker profile coming soon',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
