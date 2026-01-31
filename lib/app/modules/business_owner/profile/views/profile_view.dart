import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';

class BusinessOwnerProfileView extends GetView<ProfileController> {
  const BusinessOwnerProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: SafeArea(
        child: const Center(
          child: Text(
            'Profile Screen',
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}
