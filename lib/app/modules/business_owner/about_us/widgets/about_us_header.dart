import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/about_us_controller.dart';

class AboutUsHeader extends GetView<AboutUsController> {
  const AboutUsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 84,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 4,
            offset: const Offset(0, 4),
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
            'About us',
            style: TextStyle(
              color: Color(0xFF101727),
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
