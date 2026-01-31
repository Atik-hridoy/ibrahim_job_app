import 'package:get/get.dart';
import '../controllers/my_workers_controller.dart';

class MyWorkersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyWorkersController>(
      () => MyWorkersController(),
    );
  }
}
