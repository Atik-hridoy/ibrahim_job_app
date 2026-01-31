import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/work_details_controller.dart';

class TabsSection extends StatelessWidget {
  final WorkDetailsController controller;

  const TabsSection({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Row(
          children: [
            _buildTab('Overview', 0),
            const SizedBox(width: 16),
            _buildTab('Workers', 1),
            const SizedBox(width: 16),
            _buildTab('Attendance', 2),
          ],
        ));
  }

  Widget _buildTab(String title, int index) {
    final isSelected = controller.currentTab.value == index;
    return GestureDetector(
      onTap: () => controller.changeTab(index),
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF3164E6) : const Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: isSelected ? Colors.white : const Color(0xFF4A5565),
              fontSize: 14,
              fontFamily: 'Arial',
              fontWeight: FontWeight.w700,
              height: 1.50,
            ),
          ),
        ),
      ),
    );
  }
}
