import 'package:get/get.dart';
import '../controllers/business_owner_home_controller.dart';

class BusinessOwnerHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BusinessOwnerHomeController>(
      () => BusinessOwnerHomeController(),
    );
  }
}
