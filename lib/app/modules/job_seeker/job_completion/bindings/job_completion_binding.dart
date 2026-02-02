import 'package:get/get.dart';
import '../controllers/job_completion_controller.dart';

class JobCompletionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JobCompletionController>(
      () => JobCompletionController(),
    );
  }
}
