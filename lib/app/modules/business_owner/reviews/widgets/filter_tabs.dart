import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/reviews_controller.dart';

class FilterTabs extends GetView<ReviewsController> {
  const FilterTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildTab('All Reviews'),
        const SizedBox(width: 8),
        _buildTab('5 Stars Only'),
        const SizedBox(width: 8),
        _buildTab('Critical'),
      ],
    );
  }

  Widget _buildTab(String label) {
    return Obx(() {
      final isSelected = controller.selectedFilter.value == label;
      return GestureDetector(
        onTap: () => controller.setFilter(label),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF3164E6) : const Color(0xFFF3F4F6),
            borderRadius: BorderRadius.circular(100),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : const Color(0xFF495565),
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      );
    });
  }
}
