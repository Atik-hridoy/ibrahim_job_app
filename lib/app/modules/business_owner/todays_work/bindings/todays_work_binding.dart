import 'package:get/get.dart';
import '../controllers/todays_work_controller.dart';

class TodaysWorkBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TodaysWorkController>(() => TodaysWorkController());
  }
}
