import 'package:get/get.dart';
import '../../../../routes/app_pages.dart';

class JobCompletionController extends GetxController {
  final workDuration = '00:00:00'.obs;
  final payment = '\$0'.obs;

  @override
  void onInit() {
    super.onInit();
    // Get data from arguments
    final args = Get.arguments as Map<String, dynamic>?;
    workDuration.value = args?['workDuration'] ?? '00:00:00';
    payment.value = args?['payment'] ?? '\$0';
  }

  void backToHome() {
    Get.offAllNamed(Routes.JOB_SEEKER_HOME);
  }
}
