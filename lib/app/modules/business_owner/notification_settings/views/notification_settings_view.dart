import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/notification_settings_controller.dart';
import '../widgets/notification_header.dart';
import '../widgets/notification_toggle_item.dart';

class NotificationSettingsView extends GetView<NotificationSettingsController> {
  const NotificationSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const NotificationHeader(),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(23),
                child: Column(
                  children: [
                    Obx(() => NotificationToggleItem(
                          title: 'Worker Arrival',
                          value: controller.workerArrival.value,
                          onChanged: controller.toggleWorkerArrival,
                        )),
                    const SizedBox(height: 16),
                    Obx(() => NotificationToggleItem(
                          title: 'Job Completion',
                          value: controller.jobCompletion.value,
                          onChanged: controller.toggleJobCompletion,
                        )),
                    const SizedBox(height: 16),
                    Obx(() => NotificationToggleItem(
                          title: 'Payments',
                          value: controller.payments.value,
                          onChanged: controller.togglePayments,
                        )),
                    const SizedBox(height: 16),
                    Obx(() => NotificationToggleItem(
                          title: 'Messages',
                          value: controller.messages.value,
                          onChanged: controller.toggleMessages,
                        )),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
