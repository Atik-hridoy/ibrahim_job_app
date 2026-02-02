import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/personal_info_controller.dart';
import '../widgets/personal_info_header.dart';
import '../widgets/profile_photo_section.dart';
import '../widgets/personal_info_form.dart';
import '../widgets/save_button.dart';

class PersonalInfoView extends GetView<BusinessOwnerPersonalInfoController> {
  const PersonalInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const PersonalInfoHeader(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 30),
                    const ProfilePhotoSection(),
                    const SizedBox(height: 24),
                    const PersonalInfoForm(),
                    const SizedBox(height: 24),
                    SaveButton(onPressed: controller.onSaveChanges),
                    const SizedBox(height: 24),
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
