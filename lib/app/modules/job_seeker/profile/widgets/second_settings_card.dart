import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/job_seeker_profile_controller.dart';
import 'profile_menu_item.dart';

class SecondSettingsCard extends GetView<JobSeekerProfileController> {
  const SecondSettingsCard({super.key});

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
            icon: Icons.description_outlined,
            title: 'Terms & Conditions',
            subtitle: 'Read our terms and conditions',
            onTap: controller.onTermsConditions,
          ),
          _buildDivider(),
          ProfileMenuItem(
            icon: Icons.privacy_tip_outlined,
            title: 'Privacy Policy',
            subtitle: 'Learn about our privacy practices',
            onTap: controller.onPrivacyPolicy,
          ),
          _buildDivider(),
          ProfileMenuItem(
            icon: Icons.help_outline,
            title: 'FAQ',
            subtitle: 'Frequently asked questions',
            onTap: controller.onFaq,
          ),
          _buildDivider(),
          ProfileMenuItem(
            icon: Icons.support_agent_outlined,
            title: 'Contact Support',
            subtitle: 'Get help from our support team',
            onTap: controller.onContactSupport,
          ),
          _buildDivider(),
          ProfileMenuItem(
            icon: Icons.info_outline,
            title: 'About Us',
            subtitle: 'Learn more about our company',
            onTap: controller.onAboutUs,
          ),
          _buildDivider(),
          ProfileMenuItem(
            icon: Icons.mail_outline,
            title: 'Contact Us',
            subtitle: 'Send us a message',
            onTap: controller.onContactUs,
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
