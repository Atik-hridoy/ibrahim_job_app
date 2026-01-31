import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/business_owner_main_controller.dart';
import '../../home/views/business_owner_home_view.dart';
import '../../payment/views/payment_view.dart';
import '../../inbox/views/inbox_view.dart';
import '../../profile/views/profile_view.dart';
import '../../home/widgets/business_bottom_nav.dart';

class BusinessOwnerMainView extends GetView<BusinessOwnerMainController> {
  const BusinessOwnerMainView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => IndexedStack(
            index: controller.currentTabIndex.value,
            children: const [
              BusinessOwnerHomeView(),
              PaymentView(),
              InboxView(),
              BusinessOwnerProfileView(),
            ],
          )),
      bottomNavigationBar: Obx(() => BusinessBottomNav(
            currentIndex: controller.currentTabIndex.value,
            onTap: controller.changeTab,
          )),
    );
  }
}
