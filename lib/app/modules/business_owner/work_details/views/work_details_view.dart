import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../controllers/work_details_controller.dart';
import '../widgets/tabs_section.dart';
import '../widgets/overview_tab.dart';
import '../widgets/workers_tab.dart';
import '../widgets/attendance_tab.dart';

class WorkDetailsView extends GetView<WorkDetailsController> {
  const WorkDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF9FAFB),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, size: 20),
                      onPressed: () => Get.back(),
                      padding: EdgeInsets.zero,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Work Details',
                    style: TextStyle(
                      color: Color(0xFF101828),
                      fontSize: 18,
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.w700,
                      height: 1.50,
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Tabs
                    TabsSection(controller: controller),
                    const SizedBox(height: 20),

                    // Tab Content
                    Obx(() => controller.currentTab.value == 0
                        ? OverviewTab(controller: controller)
                        : controller.currentTab.value == 1
                            ? WorkersTab(controller: controller)
                            : AttendanceTab(controller: controller)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
