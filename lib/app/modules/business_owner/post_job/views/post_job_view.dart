import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../controllers/post_job_controller.dart';
import '../widgets/job_details_section.dart';
import '../widgets/schedule_section.dart';
import '../widgets/total_workers_section.dart';
import '../widgets/payment_section.dart';
import '../widgets/location_section.dart';
import '../widgets/additional_details_section.dart';
import '../widgets/action_buttons.dart';

class PostJobView extends GetView<PostJobController> {
  const PostJobView({super.key});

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
                    'Post a Job',
                    style: TextStyle(
                      color: Color(0xFF101727),
                      fontSize: 18,
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.w700,
                      height: 1.50,
                    ),
                  ),
                ],
              ),
            ),

            // Form Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    JobDetailsSection(controller: controller),
                    const SizedBox(height: 16),
                    ScheduleSection(controller: controller),
                    const SizedBox(height: 16),
                    TotalWorkersSection(controller: controller),
                    const SizedBox(height: 16),
                    PaymentSection(controller: controller),
                    const SizedBox(height: 16),
                    LocationSection(controller: controller),
                    const SizedBox(height: 16),
                    AdditionalDetailsSection(controller: controller),
                    const SizedBox(height: 32),
                    ActionButtons(controller: controller),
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
