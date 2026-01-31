import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/payment_controller.dart';
import '../widgets/payments_history_header.dart';
import '../widgets/spending_summary_card.dart';
import '../widgets/recent_transactions_section.dart';

class PaymentView extends GetView<PaymentController> {
  const PaymentView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: Column(
          children: [
            const PaymentsHistoryHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(26),
                child: Column(
                  children: [
                    const SpendingSummaryCard(),
                    const SizedBox(height: 24),
                    RecentTransactionsSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
