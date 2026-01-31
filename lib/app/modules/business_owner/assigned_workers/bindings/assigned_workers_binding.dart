import 'package:get/get.dart';
import '../controllers/assigned_workers_controller.dart';

class AssignedWorkersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AssignedWorkersController>(
      () => AssignedWorkersController(),
    );
  }
}
