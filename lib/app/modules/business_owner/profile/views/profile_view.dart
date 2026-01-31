import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';
import '../widgets/profile_header.dart';
import '../widgets/first_settings_card.dart';
import '../widgets/second_settings_card.dart';
import '../widgets/logout_button.dart';

class BusinessOwnerProfileView extends GetView<ProfileController> {
  const BusinessOwnerProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const ProfileHeader(),
            const SizedBox(height: 24),
            const FirstSettingsCard(),
            const SizedBox(height: 16),
            const SecondSettingsCard(),
            const SizedBox(height: 24),
            const LogoutButton(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
