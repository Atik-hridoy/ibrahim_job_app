import 'package:get/get.dart';

import '../controllers/job_seeker_wallet_controller.dart';

class JobSeekerWalletBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JobSeekerWalletController>(
      () => JobSeekerWalletController(),
    );
  }
}
