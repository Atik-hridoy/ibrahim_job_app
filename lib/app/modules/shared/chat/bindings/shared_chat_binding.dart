import 'package:get/get.dart';
import '../controllers/shared_chat_controller.dart';

class SharedChatBinding extends Bindings {
  @override
  void dependencies() {
    final contactName = Get.arguments?['contactName'] ?? 'Contact';
    final userRole = Get.arguments?['userRole'] ?? 'job_seeker';
    
    Get.lazyPut<SharedChatController>(
      () => SharedChatController(
        contactName: contactName,
        userRole: userRole,
      ),
    );
  }
}
