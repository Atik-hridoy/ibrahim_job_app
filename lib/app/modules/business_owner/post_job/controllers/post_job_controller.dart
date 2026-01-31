import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PostJobController extends GetxController {
  final jobTitleController = TextEditingController();
  final venueController = TextEditingController();
  final addressController = TextEditingController();
  final descriptionController = TextEditingController();
  final requirementsController = TextEditingController();
  final budgetController = TextEditingController();

  final selectedCategory = ''.obs;
  final selectedDate = ''.obs;
  final startTime = ''.obs;
  final endTime = ''.obs;
  final workersCount = 1.obs;

  final categories = [
    'Event Waiter',
    'Security Guard',
    'Cook Assistant',
    'Nurse',
    'Cleaner',
    'Driver',
  ];

  @override
  void onClose() {
    jobTitleController.dispose();
    venueController.dispose();
    addressController.dispose();
    descriptionController.dispose();
    requirementsController.dispose();
    budgetController.dispose();
    super.onClose();
  }

  void incrementWorkers() {
    workersCount.value++;
  }

  void decrementWorkers() {
    if (workersCount.value > 1) {
      workersCount.value--;
    }
  }

  void selectCategory(String? category) {
    if (category != null) {
      selectedCategory.value = category;
    }
  }

  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      selectedDate.value = '${picked.day}/${picked.month}/${picked.year}';
    }
  }

  Future<void> selectStartTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      startTime.value = picked.format(context);
    }
  }

  Future<void> selectEndTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      endTime.value = picked.format(context);
    }
  }

  void postJob() {
    if (jobTitleController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter job title');
      return;
    }
    if (selectedCategory.value.isEmpty) {
      Get.snackbar('Error', 'Please select a category');
      return;
    }
    if (selectedDate.value.isEmpty) {
      Get.snackbar('Error', 'Please select a date');
      return;
    }
    if (startTime.value.isEmpty || endTime.value.isEmpty) {
      Get.snackbar('Error', 'Please select start and end time');
      return;
    }
    if (budgetController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter total budget');
      return;
    }
    if (venueController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter venue name');
      return;
    }
    if (addressController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter street address');
      return;
    }

    Get.snackbar(
      'Success',
      'Job posted successfully!',
      snackPosition: SnackPosition.BOTTOM,
    );
    Get.back();
  }

  void saveAsDraft() {
    Get.snackbar(
      'Draft Saved',
      'Your job post has been saved as draft',
      snackPosition: SnackPosition.BOTTOM,
    );
    Get.back();
  }
}
