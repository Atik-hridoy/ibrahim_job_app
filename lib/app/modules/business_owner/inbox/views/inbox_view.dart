import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_app_by_ibrahim/app/routes/app_pages.dart';
import '../controllers/inbox_controller.dart';

class InboxView extends GetView<InboxController> {
  const InboxView({super.key});

  @override
  Widget build(BuildContext context) {
    // Navigate to shared inbox immediately
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Get.offNamed(
        Routes.SHARED_INBOX,
        arguments: {'userRole': 'business_owner'},
      );
    });

    return const Scaffold(
      backgroundColor: Color(0xFFF9FAFB),
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
