import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/job_seeker_profile_controller.dart';
import 'profile_menu_item.dart';

class FirstSettingsCard extends GetView<JobSeekerProfileController> {
  const FirstSettingsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          ProfileMenuItem(
            icon: Icons.person_outline,
            title: 'Personal Information',
            subtitle: 'Update your personal details',
            onTap: controller.onPersonalInformation,
          ),
          _buildDivider(),
          ProfileMenuItem(
            icon: Icons.work_outline,
            title: 'Job Preference',
            subtitle: 'Set your job preferences',
            onTap: controller.onJobPreference,
          ),
          _buildDivider(),
          ProfileMenuItem(
            icon: Icons.lock_outline,
            title: 'Security',
            subtitle: 'Change password and security settings',
            onTap: controller.onSecurity,
          ),
          _buildDivider(),
          ProfileMenuItem(
            icon: Icons.notifications_outlined,
            title: 'Notification Settings',
            subtitle: 'Manage your notification preferences',
            onTap: controller.onNotificationSettings,
          ),
          _buildDivider(),
          ProfileMenuItem(
            icon: Icons.payment_outlined,
            title: 'Payment Method',
            subtitle: 'Manage your payment options',
            onTap: controller.onPaymentMethod,
          ),
          _buildDivider(),
          ProfileMenuItem(
            icon: Icons.language_outlined,
            title: 'Language',
            subtitle: 'Choose your preferred language',
            onTap: controller.onLanguage,
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return const Padding(
      padding: EdgeInsets.only(left: 68),
      child: Divider(
        height: 1,
        thickness: 1,
        color: Color(0xFFE5E7EB),
      ),
    );
  }
}
