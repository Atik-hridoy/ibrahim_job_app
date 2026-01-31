import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/faq_controller.dart';

class FaqItem extends GetView<FaqController> {
  final String question;
  final String answer;
  final String itemKey;

  const FaqItem({
    super.key,
    required this.question,
    required this.answer,
    required this.itemKey,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isExpanded = controller.isExpanded(itemKey);
      
      return Column(
        children: [
          InkWell(
            onTap: () => controller.toggleItem(itemKey),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      question,
                      style: const TextStyle(
                        color: Color(0xFF101727),
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Icon(
                    isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    color: const Color(0xFF697282),
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded)
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
              child: Text(
                answer,
                style: const TextStyle(
                  color: Color(0xFF495565),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  height: 1.63,
                ),
              ),
            ),
        ],
      );
    });
  }
}
