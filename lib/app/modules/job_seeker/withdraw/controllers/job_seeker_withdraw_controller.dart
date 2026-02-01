import 'package:flutter/material.dart';
import 'package:get/get.dart';

class JobSeekerWithdrawController extends GetxController {
  final amountController = TextEditingController(text: '0.00');

  @override
  void onClose() {
    amountController.dispose();
    super.onClose();
  }

  void setQuickAmount(String value) {
    amountController.text = value;
  }
}
