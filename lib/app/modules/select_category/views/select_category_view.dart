import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../controllers/select_category_controller.dart';
import '../widgets/category_card.dart';

class SelectCategoryView extends GetView<SelectCategoryController> {
  const SelectCategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  const Text(
                    'Select Category',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'What kind of work are you looking for?',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Obx(
                    () => Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: CategoryCard(
                                icon: Icons.restaurant_outlined,
                                label: 'Waiter',
                                isSelected:
                                    controller.selectedCategory.value == 'Waiter',
                                onTap: () => controller.selectCategory('Waiter'),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: CategoryCard(
                                icon: Icons.healing_outlined,
                                label: 'Nursing assistant',
                                isSelected: controller.selectedCategory.value ==
                                    'Nursing assistant',
                                onTap: () =>
                                    controller.selectCategory('Nursing assistant'),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),
                        Row(
                          children: [
                            Expanded(
                              child: CategoryCard(
                                icon: Icons.cleaning_services_outlined,
                                label: 'Cleaning',
                                isSelected: controller.selectedCategory.value ==
                                    'Cleaning',
                                onTap: () =>
                                    controller.selectCategory('Cleaning'),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: CategoryCard(
                                icon: Icons.shield_outlined,
                                label: 'Security Guard',
                                isSelected: controller.selectedCategory.value ==
                                    'Security Guard',
                                onTap: () =>
                                    controller.selectCategory('Security Guard'),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),
                        Row(
                          children: [
                            Expanded(
                              child: CategoryCard(
                                icon: Icons.restaurant_menu_outlined,
                                label: 'Cook/Chef',
                                isSelected: controller.selectedCategory.value ==
                                    'Cook/Chef',
                                onTap: () =>
                                    controller.selectCategory('Cook/Chef'),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: CategoryCard(
                                icon: Icons.medical_services_outlined,
                                label: 'Hospice Care\nCaregiver',
                                isSelected: controller.selectedCategory.value ==
                                    'Hospice Care\nCaregiver',
                                onTap: () => controller
                                    .selectCategory('Hospice Care\nCaregiver'),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 46),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  if (Get.isRegistered<SelectCategoryController>()) {
                    controller.continueToHome();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4267F5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Continue',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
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
