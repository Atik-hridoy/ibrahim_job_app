import 'package:get/get.dart';

import '../controllers/job_seeker_browse_jobs_controller.dart';

class JobSeekerBrowseJobsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JobSeekerBrowseJobsController>(
      () => JobSeekerBrowseJobsController(),
    );
  }
}
