import 'package:get/get.dart';

import '../controllers/job_seeker_home_controller.dart';

class JobSeekerHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JobSeekerHomeController>(
      () => JobSeekerHomeController(),
    );
  }
}
