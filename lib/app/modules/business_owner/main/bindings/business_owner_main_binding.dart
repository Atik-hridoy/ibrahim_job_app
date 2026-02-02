import 'package:get/get.dart';
import '../../home/controllers/business_owner_home_controller.dart';
import '../../payment/controllers/payment_controller.dart';
import '../../inbox/controllers/inbox_controller.dart';
import '../../profile/controllers/profile_controller.dart';
import '../../../shared/inbox/controllers/shared_inbox_controller.dart';
import '../controllers/business_owner_main_controller.dart';

class BusinessOwnerMainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BusinessOwnerMainController>(() => BusinessOwnerMainController());
    Get.lazyPut<BusinessOwnerHomeController>(() => BusinessOwnerHomeController());
    Get.lazyPut<PaymentController>(() => PaymentController());
    Get.lazyPut<InboxController>(() => InboxController());
    Get.lazyPut<SharedInboxController>(() => SharedInboxController(userRole: 'business_owner'));
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}
