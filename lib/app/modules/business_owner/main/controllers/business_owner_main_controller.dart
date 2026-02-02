import 'package:get/get.dart';

class BusinessOwnerMainController extends GetxController {
  final currentTabIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    // Ensure we start at home tab
    currentTabIndex.value = 0;
  }

  void changeTab(int index) {
    currentTabIndex.value = index;
  }
}
