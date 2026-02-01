import 'package:get/get.dart';

import '../controllers/job_seeker_my_jobs_controller.dart';

class JobSeekerMyJobsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JobSeekerMyJobsController>(
      () => JobSeekerMyJobsController(),
    );
  }
}
