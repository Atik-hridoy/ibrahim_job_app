import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationsHeader extends StatelessWidget {
  const NotificationsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 134,
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 24, right: 24, top: 20),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => Get.back(),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: ShapeDecoration(
                    color: const Color(0xFFF9FAFB),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(41073000),
                    ),
                  ),
                  child: const Icon(
                    Icons.arrow_back,
                    color: Color(0xFF101727),
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Notifications',
                style: TextStyle(
                  color: Color(0xFF101727),
                  fontSize: 18,
                  fontFamily: 'Arial',
                  fontWeight: FontWeight.w700,
                  height: 1.56,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
