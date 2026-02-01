import 'package:get/get.dart';
import '../controllers/job_seeker_filter_controller.dart';

class JobSeekerFilterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JobSeekerFilterController>(() => JobSeekerFilterController());
  }
}
