import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/security_controller.dart';
import '../widgets/security_header.dart';
import '../widgets/change_password_card.dart';

class SecurityView extends GetView<SecurityController> {
  const SecurityView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: SafeArea(
        child: Column(
          children: [
            const SecurityHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: const ChangePasswordCard(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
