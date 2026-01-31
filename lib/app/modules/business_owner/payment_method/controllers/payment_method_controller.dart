import 'package:get/get.dart';

class PaymentMethodController extends GetxController {
  final cards = <Map<String, dynamic>>[
    {
      'id': 1,
      'type': 'Visa',
      'lastFour': '1234',
      'expiry': '12/25',
      'isDefault': true,
    },
    {
      'id': 2,
      'type': 'Mastercard',
      'lastFour': '5678',
      'expiry': '08/26',
      'isDefault': false,
    },
  ].obs;

  void onEditCard(int cardId) {
    Get.snackbar(
      'Edit Card',
      'Edit card functionality for card ID: $cardId',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void onAddNewCard() {
    Get.snackbar(
      'Add New Card',
      'Add new card functionality',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void onBack() {
    Get.back();
  }
}
