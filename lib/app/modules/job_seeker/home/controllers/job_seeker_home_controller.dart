// import 'package:get/get.dart';
//
// class JobSeekerHomeController extends GetxController {
//   // TODO: Implement JobSeekerHomeController
//
//   final count = 0.obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//   }
//
//   @override
//   void onReady() {
//     super.onReady();
//   }
//
//   @override
//   void onClose() {
//     super.onClose();
//   }
//
//   void increment() => count.value++;
// }


import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../../../core/service/api/api_service.dart';
import '../data/model/emloy_model.dart';
import '../data/model/today_jobs_model.dart';

class JobSeekerHomeController extends GetxController {
  final isLoading = false.obs;
  final employData = Rxn<EmployData>();
  final todayJobsList = Rxn<TodayJobs>();

  @override
  void onInit() {
    super.onInit();
    fetchHomeData();
    todayWork();
  }

  Future<void> fetchHomeData() async {
    try {
      isLoading.value = true;
      final response = await ApiService.get("/employee/home");
      if (response.isSuccess) {
        employData.value = EmployData.fromJson(response.data as Map<String,dynamic>);
        debugPrint("Data Loaded for: ${employData.value?.data?.date}");
      } else {
        debugPrint("Error Status: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Exception: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> todayWork() async {
    try {
      isLoading.value = true;
      final response = await ApiService.get("/job/today-jobs?page=1&limit=20");

      if (response.isSuccess) {
        todayJobsList.value = TodayJobs.fromJson(response.data as Map<String, dynamic>);
        if(todayJobsList.value?.data?.data?.isEmpty ?? true) {
          debugPrint("API Empty");
        }
      } else {
        debugPrint("Jobs Error Status: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Jobs Exception: $e");
    } finally {
      isLoading.value = false;
    }
  }

}