import 'package:get/get.dart';

class JobsController extends GetxController {
  // Observable variables
  final jobs = <Map<String, String>>[].obs;
  final isLoading = false.obs;
  final selectedJobIndex = (-1).obs;

  @override
  void onInit() {
    super.onInit();
    loadJobs();
  }



  // Business logic methods
  void loadJobs() {
    isLoading.value = true;
    
    // Simulate API call
    Future.delayed(const Duration(seconds: 1), () {
      jobs.value = [
        {
          'title': 'Flutter Developer',
          'company': 'Tech Corp',
          'location': 'Remote',
        },
        {
          'title': 'Mobile Engineer',
          'company': 'StartUp Inc',
          'location': 'New York',
        },
        {
          'title': 'Senior Developer',
          'company': 'Big Company',
          'location': 'San Francisco',
        },
      ];
      isLoading.value = false;
    });
  }

  void selectJob(int index) {
    selectedJobIndex.value = index;
  }

  void applyForJob(int index) {
    Get.snackbar(
      'Application Sent',
      'Your application for ${jobs[index]['title']} has been submitted',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void refreshJobs() {
    loadJobs();
  }
}
