import 'package:get/get.dart';
import '../controllers/personal_info_controller.dart';

class BusinessOwnerPersonalInfoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BusinessOwnerPersonalInfoController>(
      () => BusinessOwnerPersonalInfoController(),
    );
  }
}
