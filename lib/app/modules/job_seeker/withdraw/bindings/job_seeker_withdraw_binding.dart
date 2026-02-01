import 'package:get/get.dart';

import '../controllers/job_seeker_withdraw_controller.dart';

class JobSeekerWithdrawBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JobSeekerWithdrawController>(
      () => JobSeekerWithdrawController(),
    );
  }
}
