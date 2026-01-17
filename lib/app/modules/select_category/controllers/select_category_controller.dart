import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class SelectCategoryController extends GetxController {
  final selectedCategory = ''.obs;

  final List<Map<String, String>> categories = [
    {'title': 'Waiter', 'icon': '🍽️'},
    {'title': 'Nursing assistant', 'icon': '🏥'},
    {'title': 'Cleaning', 'icon': '🧹'},
    {'title': 'Security Guard', 'icon': '🛡️'},
    {'title': 'Cook/Chef', 'icon': '👨‍🍳'},
    {'title': 'Hospice Care\nCaregiver', 'icon': '❤️'},
  ];

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  void continueToHome() {
    if (selectedCategory.value.isEmpty) {
      Get.snackbar(
        'Error',
        'Please select a category',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    Get.offAllNamed(Routes.PENDING_APPROVAL);
  }
}
