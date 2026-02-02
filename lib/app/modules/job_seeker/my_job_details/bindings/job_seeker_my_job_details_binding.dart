import 'package:get/get.dart';
import '../controllers/job_seeker_my_job_details_controller.dart';

class JobSeekerMyJobDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JobSeekerMyJobDetailsController>(
      () => JobSeekerMyJobDetailsController(),
    );
  }
}
