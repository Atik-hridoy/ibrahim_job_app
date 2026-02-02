import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/personal_info_controller.dart';
import 'info_field.dart';

class PersonalInfoForm extends GetView<BusinessOwnerPersonalInfoController> {
  const PersonalInfoForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 23),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
            spreadRadius: -2,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 6,
            offset: const Offset(0, 4),
            spreadRadius: -1,
          ),
        ],
      ),
      child: Column(
        children: [
          InfoField(
            icon: Icons.person_outline,
            label: 'Full Name',
            controller: controller.fullNameController,
          ),
          const Divider(height: 1, thickness: 1, color: Color(0xFFF2F4F6)),
          InfoField(
            icon: Icons.email_outlined,
            label: 'Email Address',
            controller: controller.emailController,
            keyboardType: TextInputType.emailAddress,
          ),
          const Divider(height: 1, thickness: 1, color: Color(0xFFF2F4F6)),
          InfoField(
            icon: Icons.phone_outlined,
            label: 'Phone Number',
            controller: controller.phoneController,
            keyboardType: TextInputType.phone,
          ),
          const Divider(height: 1, thickness: 1, color: Color(0xFFF2F4F6)),
          InfoField(
            icon: Icons.location_on_outlined,
            label: 'Address',
            controller: controller.addressController,
          ),
          const Divider(height: 1, thickness: 1, color: Color(0xFFF2F4F6)),
          InfoField(
            icon: Icons.business_outlined,
            label: 'About Business',
            controller: controller.aboutBusinessController,
            maxLines: 5,
            placeholder: 'Tell workers about your business',
          ),
        ],
      ),
    );
  }
}
