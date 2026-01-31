import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/payment_controller.dart';
import 'payment_transaction_item.dart';

class RecentTransactionsSection extends GetView<PaymentController> {
  const RecentTransactionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Recent Transactions',
              style: TextStyle(
                color: Color(0xFF101727),
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            GestureDetector(
              onTap: controller.onFilter,
              child: Row(
                children: [
                  const Icon(
                    Icons.filter_list,
                    color: Color(0xFF3164E6),
                    size: 16,
                  ),
                  const SizedBox(width: 3),
                  const Text(
                    'Filter',
                    style: TextStyle(
                      color: Color(0xFF3164E6),
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.transactions.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final transaction = controller.transactions[index];
            return PaymentTransactionItem(
              title: transaction['title'] as String,
              worker: transaction['worker'] as String,
              date: transaction['date'] as String,
              amount: transaction['amount'] as double,
              status: transaction['status'] as String,
              onTap: () => controller.onTransactionTap(index),
            );
          },
        ),
      ],
    );
  }
}
