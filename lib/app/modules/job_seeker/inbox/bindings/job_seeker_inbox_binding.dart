import 'package:get/get.dart';

import '../controllers/job_seeker_inbox_controller.dart';

class JobSeekerInboxBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JobSeekerInboxController>(
      () => JobSeekerInboxController(),
    );
  }
}
