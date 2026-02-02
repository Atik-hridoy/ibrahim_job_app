import 'package:get/get.dart';

class NotificationSettingsController extends GetxController {
  // Job Notifications
  final newJobAlerts = false.obs;
  final applicationUpdates = true.obs;
  final shiftReminders = true.obs;

  // Delivery Channels
  final pushNotifications = false.obs;
  final emailNotifications = true.obs;
  final smsNotifications = true.obs;

  void toggleNewJobAlerts(bool value) {
    newJobAlerts.value = value;
  }

  void toggleApplicationUpdates(bool value) {
    applicationUpdates.value = value;
  }

  void toggleShiftReminders(bool value) {
    shiftReminders.value = value;
  }

  void togglePushNotifications(bool value) {
    pushNotifications.value = value;
  }

  void toggleEmailNotifications(bool value) {
    emailNotifications.value = value;
  }

  void toggleSmsNotifications(bool value) {
    smsNotifications.value = value;
  }
}
