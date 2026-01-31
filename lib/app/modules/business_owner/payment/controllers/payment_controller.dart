import 'package:get/get.dart';

class PaymentController extends GetxController {
  final thisMonthSpending = 442.75.obs;
  final allTimeSpending = 442.75.obs;

  final transactions = [
    {
      'title': 'Private Nurse',
      'worker': 'Sarah Johnson',
      'date': 'Dec 28, 2025',
      'amount': -207.00,
      'status': 'Paid',
    },
    {
      'title': 'Cook',
      'worker': 'Alex Chen',
      'date': 'Dec 20, 2025',
      'amount': -126.50,
      'status': 'Paid',
    },
    {
      'title': 'Security Guard',
      'worker': 'Mike Brown',
      'date': 'Dec 15, 2025',
      'amount': -109.25,
      'status': 'Paid',
    },
    {
      'title': 'Cleaner',
      'worker': 'Emily White',
      'date': 'Dec 10, 2025',
      'amount': -74.75,
      'status': 'Refunded',
    },
  ];

  void onFilter() {
    Get.snackbar(
      'Filter',
      'Filter functionality will be implemented',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void onTransactionTap(int index) {
    // Navigate to transaction details
  }

  void onBack() {
    Get.back();
  }
}
