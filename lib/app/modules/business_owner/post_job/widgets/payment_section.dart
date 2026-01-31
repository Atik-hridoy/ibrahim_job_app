import 'package:flutter/material.dart';
import '../controllers/post_job_controller.dart';

class PaymentSection extends StatelessWidget {
  final PostJobController controller;

  const PaymentSection({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(width: 1.24, color: const Color(0xFFF2F4F6)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x19000000),
            blurRadius: 2,
            offset: Offset(0, 1),
            spreadRadius: -1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.attach_money, size: 20, color: Color(0xFF3164E6)),
              const SizedBox(width: 8),
              const Text(
                'Payment',
                style: TextStyle(
                  color: Color(0xFF101727),
                  fontSize: 16,
                  fontFamily: 'Arial',
                  fontWeight: FontWeight.w700,
                  height: 1.50,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Total Budget *',
            style: TextStyle(
              color: Color(0xFF101828),
              fontSize: 14,
              fontFamily: 'Arial',
              fontWeight: FontWeight.w400,
              height: 1.50,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(width: 1.24, color: const Color(0xFFE5E7EB)),
            ),
            child: Row(
              children: [
                const Text(
                  '\$',
                  style: TextStyle(
                    color: Color(0xFF697282),
                    fontSize: 16,
                    fontFamily: 'Arial',
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: controller.budgetController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: '0',
                      hintStyle: TextStyle(
                        color: Color(0xFF858585),
                        fontSize: 18,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                    ),
                    style: const TextStyle(
                      fontSize: 18,
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
