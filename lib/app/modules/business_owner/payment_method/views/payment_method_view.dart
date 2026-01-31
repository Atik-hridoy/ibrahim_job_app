import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/payment_method_controller.dart';
import '../widgets/payment_header.dart';
import '../widgets/payment_card_item.dart';
import '../widgets/add_card_button.dart';
import '../widgets/security_notice.dart';

class PaymentMethodView extends GetView<PaymentMethodController> {
  const PaymentMethodView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const PaymentHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(23),
                child: Column(
                  children: [
                    Obx(() => Column(
                          children: controller.cards
                              .map((card) => Padding(
                                    padding: const EdgeInsets.only(bottom: 16),
                                    child: PaymentCardItem(
                                      cardType: card['type'],
                                      lastFourDigits: card['lastFour'],
                                      expiryDate: card['expiry'],
                                      isDefault: card['isDefault'],
                                      onEdit: () => controller.onEditCard(card['id']),
                                    ),
                                  ))
                              .toList(),
                        )),
                    AddCardButton(onPressed: controller.onAddNewCard),
                    const SizedBox(height: 16),
                    const SecurityNotice(),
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
