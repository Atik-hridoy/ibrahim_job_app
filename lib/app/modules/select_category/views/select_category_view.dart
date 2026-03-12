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
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          // const SizedBox(height: 30),
          Obx(() {
            if (controller.isLoading.value && controller.categoryList.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            return Expanded(
              child: RefreshIndicator(
                backgroundColor: Colors.white,
                color: Colors.blueGrey,
                onRefresh: ()async{
                 await controller.workCategory();
                },
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: AlwaysScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                      childAspectRatio: 1.1,
                    ),
                    itemCount: controller.categoryList.length,
                    itemBuilder: (context, index) {
                      final category = controller.categoryList[index];
                      return Obx(()=>CategoryCard(
                        imageUrl: category.image,
                          label: category.name ?? "",
                          isSelected: controller.selectedCategory.value == category.sId,
                          onTap: () {
                            controller.selectCategory(category.sId ?? "");
                          },
                        ),
                      );
                    },
                  ),
                ),
              ),
            );
          }
          ),
          // Spacer(),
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
