import 'package:get/get.dart';
import '../controllers/shared_inbox_controller.dart';

class SharedInboxBinding extends Bindings {
  @override
  void dependencies() {
    final userRole = Get.arguments?['userRole'] ?? 'job_seeker';
    Get.lazyPut<SharedInboxController>(
      () => SharedInboxController(userRole: userRole),
    );
  }
}
