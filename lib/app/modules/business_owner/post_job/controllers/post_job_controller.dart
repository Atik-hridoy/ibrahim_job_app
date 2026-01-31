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
  final isEditMode = false.obs;

  final categories = [
    'Event Waiter',
    'Security Guard',
    'Cook Assistant',
    'Nurse',
    'Cleaner',
    'Driver',
  ];

  @override
  void onInit() {
    super.onInit();
    // Check if we're in edit mode
    if (Get.arguments != null && Get.arguments is Map) {
      final args = Get.arguments as Map<String, dynamic>;
      if (args['isEdit'] == true && args['jobData'] != null) {
        isEditMode.value = true;
        _loadJobData(args['jobData']);
      }
    }
  }

  void _loadJobData(Map<String, dynamic> jobData) {
    jobTitleController.text = jobData['title'] ?? '';
    
    // Match category - if exact match not found, try to find partial match or set empty
    String category = jobData['category'] ?? '';
    if (categories.contains(category)) {
      selectedCategory.value = category;
    } else {
      // Try to find a category that contains the job category
      final matchedCategory = categories.firstWhere(
        (cat) => cat.toLowerCase().contains(category.toLowerCase()),
        orElse: () => '',
      );
      selectedCategory.value = matchedCategory;
    }
    
    selectedDate.value = jobData['date'] ?? '';
    startTime.value = jobData['time']?.split(' - ')[0] ?? '';
    endTime.value = jobData['time']?.split(' - ')[1] ?? '';
    workersCount.value = int.tryParse(jobData['workersCount'] ?? '1') ?? 1;
    budgetController.text =
        jobData['ratePerWorker']?.replaceAll('\$', '') ?? '';
    venueController.text = jobData['location'] ?? '';
    addressController.text = jobData['address'] ?? '';
    descriptionController.text = jobData['description'] ?? '';
    if (jobData['requirements'] != null && jobData['requirements'] is List) {
      requirementsController.text =
          (jobData['requirements'] as List).join('\n');
    }
  }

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

    if (isEditMode.value) {
      // Navigate back to Job Details with updated flag
      Get.back(result: {'updated': true});
    } else {
      Get.snackbar(
        'Success',
        'Job posted successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
      Get.back();
    }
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
