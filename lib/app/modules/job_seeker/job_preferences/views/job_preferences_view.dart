import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/job_preferences_controller.dart';

class JobPreferencesView extends GetView<JobPreferencesController> {
  const JobPreferencesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF0A0A0A)),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Job Preferences',
          style: TextStyle(
            color: Color(0xFF0A0A0A),
            fontSize: 18,
            fontFamily: 'Arial',
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text(
              'Cancel',
              style: TextStyle(
                color: Color(0xFF4A5565),
                fontSize: 14,
                fontFamily: 'Arial',
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.3,
                ),
                itemCount: controller.jobCategories.length,
                itemBuilder: (context, index) {
                  final category = controller.jobCategories[index];
                  final categoryName = category['name'] as String;
                  final icon = category['icon'] as String;

                  return Obx(() {
                    final isSelected = controller.isSelected(categoryName);
                    return InkWell(
                      onTap: () => controller.toggleCategory(categoryName),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFFECF1FD)
                              : const Color(0xFFF9FAFB),
                          border: Border.all(
                            width: 1.22,
                            color: isSelected
                                ? const Color(0xFFDBEAFE)
                                : const Color(0xFFF2F4F6),
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              icon,
                              style: const TextStyle(fontSize: 32),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              categoryName,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: isSelected
                                    ? const Color(0xFF3164E6)
                                    : const Color(0xFF495565),
                                fontSize: 14,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  });
                },
              ),
            ),
          ),
          // Save Preferences Button
          Padding(
            padding: const EdgeInsets.all(24),
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: controller.savePreferences,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3164E6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Save Preferences',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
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
