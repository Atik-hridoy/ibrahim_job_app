import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/security_controller.dart';

class SecurityHeader extends GetView<SecurityController> {
  const SecurityHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 84,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, size: 24),
            onPressed: controller.onBack,
            padding: EdgeInsets.zero,
          ),
          const SizedBox(width: 8),
          const Text(
            'Security',
            style: TextStyle(
              color: Color(0xFF0A0A0A),
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
