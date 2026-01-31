import 'package:get/get.dart';

class NotificationSettingsController extends GetxController {
  final workerArrival = true.obs;
  final jobCompletion = true.obs;
  final payments = true.obs;
  final messages = true.obs;

  void toggleWorkerArrival(bool value) {
    workerArrival.value = value;
  }

  void toggleJobCompletion(bool value) {
    jobCompletion.value = value;
  }

  void togglePayments(bool value) {
    payments.value = value;
  }

  void toggleMessages(bool value) {
    messages.value = value;
  }

  void onBack() {
    Get.back();
  }
}
