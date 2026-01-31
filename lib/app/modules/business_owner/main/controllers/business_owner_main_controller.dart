import 'package:get/get.dart';

class BusinessOwnerMainController extends GetxController {
  final currentTabIndex = 0.obs;

  void changeTab(int index) {
    currentTabIndex.value = index;
  }
}
