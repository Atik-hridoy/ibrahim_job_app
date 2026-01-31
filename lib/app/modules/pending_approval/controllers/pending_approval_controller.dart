import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class PendingApprovalController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    // Auto navigate to job seeker home after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      Get.offAllNamed(Routes.JOB_SEEKER_HOME);
    });
  }
}
