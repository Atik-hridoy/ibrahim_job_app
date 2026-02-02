import 'package:get/get.dart';

class JobPreferencesController extends GetxController {
  final selectedCategories = <String>[].obs;

  final jobCategories = [
    {'name': 'Waiter', 'icon': '🍽️'},
    {'name': 'Nursing assistant', 'icon': '🩺'},
    {'name': 'Cleaning', 'icon': '🧹'},
    {'name': 'Security Guard', 'icon': '🛡️'},
    {'name': 'Cook/Chef', 'icon': '👨‍🍳'},
    {'name': 'Hospice Care\nCaregiver', 'icon': '❤️'},
  ];

  @override
  void onInit() {
    super.onInit();
    // Pre-select some categories for demo
    selectedCategories.addAll(['Cleaning', 'Cook/Chef']);
  }

  void toggleCategory(String category) {
    if (selectedCategories.contains(category)) {
      selectedCategories.remove(category);
    } else {
      selectedCategories.add(category);
    }
  }

  bool isSelected(String category) {
    return selectedCategories.contains(category);
  }

  void savePreferences() {
    Get.back();
    Get.snackbar(
      'Success',
      '${selectedCategories.length} job preferences saved',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
