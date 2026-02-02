import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/notification_settings_controller.dart';

class NotificationSettingsView extends GetView<NotificationSettingsController> {
  const NotificationSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Notification Settings',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),
            // Job Notifications Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'JOB NOTIFICATIONS',
                style: TextStyle(
                  color: Color(0xFF9CA3AF),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Obx(() => _buildToggleItem(
                        title: 'New Job Alerts',
                        subtitle:
                            'Get notified when new jobs matching your\npreferences are posted',
                        value: controller.newJobAlerts.value,
                        onChanged: controller.toggleNewJobAlerts,
                      )),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  Obx(() => _buildToggleItem(
                        title: 'Application Updates',
                        subtitle: 'Receive updates about your job applications',
                        value: controller.applicationUpdates.value,
                        onChanged: controller.toggleApplicationUpdates,
                      )),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  Obx(() => _buildToggleItem(
                        title: 'Shift Reminders',
                        subtitle:
                            'Get reminded 30 minutes before your shift\nstarts',
                        value: controller.shiftReminders.value,
                        onChanged: controller.toggleShiftReminders,
                        isLast: true,
                      )),
                ],
              ),
            ),
            const SizedBox(height: 32),
            // Delivery Channels Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'DELIVERY CHANNELS',
                style: TextStyle(
                  color: Color(0xFF9CA3AF),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Obx(() => _buildToggleItem(
                        title: 'Push Notifications',
                        subtitle: 'Receive notifications in-app',
                        value: controller.pushNotifications.value,
                        onChanged: controller.togglePushNotifications,
                      )),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  Obx(() => _buildToggleItem(
                        title: 'Email',
                        subtitle: 'Receive notifications via email',
                        value: controller.emailNotifications.value,
                        onChanged: controller.toggleEmailNotifications,
                      )),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  Obx(() => _buildToggleItem(
                        title: 'SMS',
                        subtitle: 'Receive text message notifications',
                        value: controller.smsNotifications.value,
                        onChanged: controller.toggleSmsNotifications,
                        isLast: true,
                      )),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Info Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.notifications_outlined,
                    color: Color(0xFF3164E6),
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Stay Updated',
                          style: TextStyle(
                            color: Color(0xFF3164E6),
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'We recommend keeping job alerts and shift reminders enabled to never miss opportunities and stay on time.',
                          style: TextStyle(
                            color: const Color(0xFF3164E6).withValues(alpha: 0.8),
                            fontSize: 12,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleItem({
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
    bool isLast = false,
  }) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: isLast ? 16 : 12,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF101828),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF3164E6),
          ),
        ],
      ),
    );
  }
}
