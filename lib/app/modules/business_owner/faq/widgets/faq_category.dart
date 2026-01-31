import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/faq_controller.dart';
import 'faq_item.dart';

class FaqCategory extends GetView<FaqController> {
  final String title;
  final List<Map<String, String>> items;

  const FaqCategory({
    super.key,
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF4A5565),
            fontSize: 14,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.70,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: const Color(0xFFF2F4F6),
              width: 1.24,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 2,
                offset: const Offset(0, 1),
                spreadRadius: -1,
              ),
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 3,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Column(
            children: items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final key = '$title-$index';
              
              return Column(
                children: [
                  if (index > 0)
                    const Divider(
                      height: 1,
                      thickness: 1.24,
                      color: Color(0xFFF8FAFB),
                    ),
                  FaqItem(
                    question: item['question']!,
                    answer: item['answer']!,
                    itemKey: key,
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
