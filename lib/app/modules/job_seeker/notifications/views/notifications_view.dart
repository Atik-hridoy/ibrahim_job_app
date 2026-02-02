import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/notifications_controller.dart';
import '../widgets/notifications_header.dart';
import '../widgets/notification_card.dart';

class NotificationsView extends GetView<NotificationsController> {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Column(
        children: [
          const NotificationsHeader(),
          Expanded(
            child: Obx(
              () => ListView.separated(
                padding: const EdgeInsets.fromLTRB(25, 20, 25, 24),
                itemCount: controller.notifications.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final notification = controller.notifications[index];
                  return NotificationCard(
                    title: notification.title,
                    message: notification.message,
                    time: notification.time,
                    iconColor: notification.iconColor,
                    isRead: notification.isRead,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
