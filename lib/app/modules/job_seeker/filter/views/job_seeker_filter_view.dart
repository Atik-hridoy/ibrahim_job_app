import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../controllers/job_seeker_filter_controller.dart';

class JobSeekerFilterView extends GetView<JobSeekerFilterController> {
  const JobSeekerFilterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSortBySection(),
                    const SizedBox(height: 16),
                    _buildJobCategoriesSection(),
                    const SizedBox(height: 16),
                    _buildPayRangeSection(),
                    const SizedBox(height: 16),
                    _buildDistanceSection(),
                    const SizedBox(height: 16),
                    _buildDateRangeSection(context),
                    const SizedBox(height: 16),
                    _buildShiftDurationSection(),
                  ],
                ),
              ),
            ),
            _buildBottomActions(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      height: 80,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(999),
            onTap: () => Get.back(),
            child: Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: Color(0xFFF9FAFB),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_back,
                color: Color(0xFF101727),
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Text(
            'Filter',
            style: TextStyle(
              fontSize: 18,
              fontFamily: 'Arial',
              fontWeight: FontWeight.w700,
              color: Color(0xFF101727),
              height: 1.50,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSortBySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 20,
          child: Row(
            children: [
              Icon(Icons.sort, size: 16, color: Color(0xFF3164E6)),
              SizedBox(width: 8),
              Text(
                'Sort By',
                style: TextStyle(
                  color: Color(0xFF101828),
                  fontSize: 16,
                  fontFamily: 'Arial',
                  fontWeight: FontWeight.w700,
                  height: 1.50,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Obx(
          () => SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: controller.sortByOptions.map((option) {
                final isSelected = controller.selectedSortBy.value == option;
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: InkWell(
                    onTap: () => controller.selectedSortBy.value = option,
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      width: 80,
                      height: 36,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFEFF6FF)
                            : Colors.white,
                        border: Border.all(
                          width: 1.22,
                          color: isSelected
                              ? const Color(0xFF3164E6)
                              : const Color(0xFFE5E7EB),
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        option,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isSelected
                              ? const Color(0xFF3164E6)
                              : const Color(0xFF101727),
                          fontSize: 12,
                          fontFamily: 'Arial',
                          fontWeight: FontWeight.w700,
                          height: 1.33,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildJobCategoriesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 20,
          child: Text(
            'Job Categories',
            style: TextStyle(
              color: Color(0xFF101828),
              fontSize: 16,
              fontFamily: 'Arial',
              fontWeight: FontWeight.w700,
              height: 1.50,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          height: 81,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(width: 1.22, color: const Color(0xFFE5E7EB)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Obx(
            () => Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                border: Border.all(width: 1.24, color: const Color(0xFFE5E7EB)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: controller.selectedCategory.value,
                  hint: const Text(
                    'Select Category',
                    style: TextStyle(
                      color: Color(0x7F111726),
                      fontSize: 14,
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.w400,
                      height: 1.50,
                    ),
                  ),
                  isExpanded: true,
                  icon: const Icon(
                    Icons.keyboard_arrow_down,
                    color: Color(0xFF697282),
                  ),
                  items: controller.categories.map((category) {
                    return DropdownMenuItem<String>(
                      value: category,
                      child: Text(
                        category,
                        style: const TextStyle(
                          fontSize: 14,
                          fontFamily: 'Arial',
                          color: Color(0xFF101727),
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) =>
                      controller.selectedCategory.value = value,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPayRangeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 20,
          child: Row(
            children: [
              Icon(Icons.attach_money, size: 16, color: Color(0xFF3164E6)),
              SizedBox(width: 8),
              Text(
                'Pay Range',
                style: TextStyle(
                  color: Color(0xFF101828),
                  fontSize: 16,
                  fontFamily: 'Arial',
                  fontWeight: FontWeight.w700,
                  height: 1.50,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(20, 17, 20, 17),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(width: 1.22, color: const Color(0xFFE5E7EB)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$${controller.payRange.value.start.toInt()}',
                      style: const TextStyle(
                        color: Color(0xFF3164E6),
                        fontSize: 18,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                        height: 1.56,
                      ),
                    ),
                    const Text(
                      'to',
                      style: TextStyle(
                        color: Color(0xFF697282),
                        fontSize: 14,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w400,
                        height: 1.43,
                      ),
                    ),
                    Text(
                      '\$${controller.payRange.value.end.toInt()}',
                      style: const TextStyle(
                        color: Color(0xFF3164E6),
                        fontSize: 18,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                        height: 1.56,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Obx(
                () => SliderTheme(
                  data: SliderTheme.of(Get.context!).copyWith(
                    activeTrackColor: const Color(0xFF3164E6),
                    inactiveTrackColor: const Color(0xFFE5E7EB),
                    thumbColor: const Color(0xFF3164E6),
                    overlayColor: const Color(0xFF3164E6).withOpacity(0.1),
                    trackHeight: 8,
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 8,
                    ),
                  ),
                  child: RangeSlider(
                    values: controller.payRange.value,
                    min: 0,
                    max: 100,
                    divisions: 100,
                    onChanged: (val) => controller.payRange.value = val,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDistanceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 20,
          child: Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 16,
                color: Color(0xFF3164E6),
              ),
              SizedBox(width: 8),
              Text(
                'Distance',
                style: TextStyle(
                  color: Color(0xFF101828),
                  fontSize: 16,
                  fontFamily: 'Arial',
                  fontWeight: FontWeight.w700,
                  height: 1.50,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(20, 17, 20, 17),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(width: 1.22, color: const Color(0xFFE5E7EB)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${controller.distanceRange.value.start.toInt()} km',
                      style: const TextStyle(
                        color: Color(0xFF3164E6),
                        fontSize: 18,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                        height: 1.56,
                      ),
                    ),
                    Text(
                      '${controller.distanceRange.value.end.toInt()} km',
                      style: const TextStyle(
                        color: Color(0xFF3164E6),
                        fontSize: 18,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                        height: 1.56,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Obx(
                () => SliderTheme(
                  data: SliderTheme.of(Get.context!).copyWith(
                    activeTrackColor: const Color(0xFF3164E6),
                    inactiveTrackColor: const Color(0xFFE5E7EB),
                    thumbColor: const Color(0xFF3164E6),
                    overlayColor: const Color(0xFF3164E6).withOpacity(0.1),
                    trackHeight: 8,
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 8,
                    ),
                  ),
                  child: RangeSlider(
                    values: controller.distanceRange.value,
                    min: 0,
                    max: 200,
                    divisions: 200,
                    onChanged: (val) => controller.distanceRange.value = val,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDateRangeSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 20,
          child: Row(
            children: [
              Icon(
                Icons.calendar_today_outlined,
                size: 16,
                color: Color(0xFF3164E6),
              ),
              SizedBox(width: 8),
              Text(
                'Date Range',
                style: TextStyle(
                  color: Color(0xFF101828),
                  fontSize: 16,
                  fontFamily: 'Arial',
                  fontWeight: FontWeight.w700,
                  height: 1.50,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(20, 17, 20, 17),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(width: 1.22, color: const Color(0xFFE5E7EB)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Start Date',
                style: TextStyle(
                  color: Color(0xFF495565),
                  fontSize: 12,
                  fontFamily: 'Arial',
                  fontWeight: FontWeight.w400,
                  height: 1.33,
                ),
              ),
              const SizedBox(height: 8),
              Obx(
                () => InkWell(
                  onTap: () => controller.selectStartDate(context),
                  child: Container(
                    height: 48,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF9FAFB),
                      border: Border.all(
                        width: 1.24,
                        color: const Color(0xFFE5E7EB),
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          controller.startDate.value != null
                              ? DateFormat(
                                  'dd/MM/yyyy',
                                ).format(controller.startDate.value!)
                              : 'DD/MM/YYYY',
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Arial',
                            fontWeight: FontWeight.w400,
                            height: 1.50,
                          ),
                        ),
                        const Icon(
                          Icons.calendar_today,
                          size: 20,
                          color: Color(0xFF697282),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'End Date',
                style: TextStyle(
                  color: Color(0xFF495565),
                  fontSize: 12,
                  fontFamily: 'Arial',
                  fontWeight: FontWeight.w400,
                  height: 1.33,
                ),
              ),
              const SizedBox(height: 8),
              Obx(
                () => InkWell(
                  onTap: () => controller.selectEndDate(context),
                  child: Container(
                    height: 48,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF9FAFB),
                      border: Border.all(
                        width: 1.24,
                        color: const Color(0xFFE5E7EB),
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          controller.endDate.value != null
                              ? DateFormat(
                                  'dd/MM/yyyy',
                                ).format(controller.endDate.value!)
                              : 'DD/MM/YYYY',
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Arial',
                            fontWeight: FontWeight.w400,
                            height: 1.50,
                          ),
                        ),
                        const Icon(
                          Icons.calendar_today,
                          size: 20,
                          color: Color(0xFF697282),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildShiftDurationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 20,
          child: Row(
            children: [
              Icon(Icons.access_time, size: 16, color: Color(0xFF3164E6)),
              SizedBox(width: 8),
              Text(
                'Shift Duration',
                style: TextStyle(
                  color: Color(0xFF101828),
                  fontSize: 16,
                  fontFamily: 'Arial',
                  fontWeight: FontWeight.w700,
                  height: 1.50,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Obx(
          () => Row(
            children: controller.shiftDurations.map((shift) {
              final isSelected =
                  controller.selectedShiftDuration.value == shift['label'];
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: InkWell(
                    onTap: () => controller.selectedShiftDuration.value =
                        shift['label'] as String,
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      height: 66,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFEFF6FF)
                            : Colors.white,
                        border: Border.all(
                          width: 1.22,
                          color: isSelected
                              ? const Color(0xFF3164E6)
                              : const Color(0xFFE5E7EB),
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            shift['label'] as String,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Color(0xFF101727),
                              fontSize: 14,
                              fontFamily: 'Arial',
                              fontWeight: FontWeight.w700,
                              height: 1.43,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            shift['duration'] as String,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Color(0xFF697282),
                              fontSize: 12,
                              fontFamily: 'Arial',
                              fontWeight: FontWeight.w400,
                              height: 1.33,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomActions() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 48,
              child: OutlinedButton(
                onPressed: () => Get.back(),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFFE5E7EB), width: 1.22),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Cancel',
                  style: TextStyle(
                    color: Color(0xFF101727),
                    fontSize: 14,
                    fontFamily: 'Arial',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: () => controller.applyFilters(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3164E6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Apply Filter',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontFamily: 'Arial',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
