import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:job_app_by_ibrahim/app/config/api/api_enpoint.dart';
import 'package:job_app_by_ibrahim/app/core/service/api/api_service.dart';
import '../../../core/utils/log/app_log.dart';
import '../../../routes/app_pages.dart';
import '../data/model/work_category_model.dart';

class SelectCategoryController extends GetxController {
  final selectedCategory = ''.obs;
  final isLoading = false.obs;
  final categoryList = <Data>[].obs;
  final isUpdating = false.obs;
  final selectedCategoryId = ''.obs;

  String?userId;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments is Map) {
      userId = Get.arguments['userId'];
    }
    appLog("SelectCategoryController UserID: $userId");
    workCategory();
  }

  Future<void> workCategory() async {
    isLoading.value = true;
    try {
      var response = await ApiService.get(ApiEndPoint.workCategory);
      if (response.isSuccess) {
        WorkCategory workCategory = WorkCategory.fromJson(
          response.data as Map<String, dynamic>,
        );
        if (workCategory.data != null) {
          categoryList.value = workCategory.data!;
        }
      }
    } catch (e) {
      debugPrint("Error : $e");
    } finally {
      isLoading.value = false;
    }
  }

  void selectCategory(String categoryId) {
    selectedCategory.value = categoryId;
  }

  Future<void> continueToHome() async {
    if (selectedCategory.value.isEmpty) {
      Get.snackbar(
        'Error',
        'Please select a category',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isUpdating.value = true;

    try {
      Map<String, String> body = {"category": selectedCategory.value};

      var response = await ApiService.patch(
        "${ApiEndPoint.localServer}${ApiEndPoint.uploadDocument}$userId",
        body: body,
      );
      if (response.isSuccess) {
        Get.offAllNamed(Routes.PENDING_APPROVAL);
      }
    } catch (e) {
      debugPrint("Update Error : $e");
    } finally {
      isLoading.value = false;
    }
  }

  // void  continueToHome(){
  //   if (selectedCategory.value.isEmpty) {
  //         Get.snackbar(
  //           'Error',
  //           'Please select a category',
  //           snackPosition: SnackPosition.BOTTOM,
  //         );
  //         return;
  //       }
  // }
}
