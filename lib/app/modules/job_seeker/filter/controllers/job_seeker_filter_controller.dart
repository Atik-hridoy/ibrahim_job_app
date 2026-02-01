import 'package:flutter/material.dart';
import 'package:get/get.dart';

class JobSeekerFilterController extends GetxController {
  // Sort By
  final selectedSortBy = 'Recent'.obs;
  final sortByOptions = ['Nearest', 'Highest', 'Lowest', 'Recent'];

  // Job Categories
  final selectedCategory = Rxn<String>();
  final categories = [
    'Waiter',
    'Chef',
    'Bartender',
    'Hostess',
    'Security',
    'Cleaner',
  ];

  // Pay Range
  final payRange = const RangeValues(10, 45).obs;

  // Distance Range
  final distanceRange = const RangeValues(10, 111).obs;

  // Date Range
  final startDate = Rxn<DateTime>();
  final endDate = Rxn<DateTime>();

  // Shift Duration
  final selectedShiftDuration = 'Short'.obs;
  final shiftDurations = [
    {'label': 'Short', 'duration': '< 4 hrs'},
    {'label': 'Medium', 'duration': '4-8 hrs'},
    {'label': 'Long', 'duration': '8+ hrs'},
  ];

  void resetFilters() {
    selectedSortBy.value = 'Recent';
    selectedCategory.value = null;
    payRange.value = const RangeValues(10, 45);
    distanceRange.value = const RangeValues(10, 111);
    startDate.value = null;
    endDate.value = null;
    selectedShiftDuration.value = 'Short';
  }

  void applyFilters() {
    // Logic to filter jobs based on current values
    Get.back();
  }

  Future<void> selectStartDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: startDate.value ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      startDate.value = picked;
    }
  }

  Future<void> selectEndDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: endDate.value ?? DateTime.now(),
      firstDate: startDate.value ?? DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      endDate.value = picked;
    }
  }
}
