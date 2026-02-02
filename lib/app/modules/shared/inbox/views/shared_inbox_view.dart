import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../routes/app_pages.dart';
import '../../../job_seeker/home/widgets/bottom_navigation.dart';
import '../controllers/shared_inbox_controller.dart';
import '../widgets/inbox_header.dart';
import '../widgets/message_card.dart';

class SharedInboxView extends GetView<SharedInboxController> {
  const SharedInboxView({super.key});

  @override
  Widget build(BuildContext context) {
    final isJobSeeker = controller.userRole == 'job_seeker';
    
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Stack(
        children: [
          Column(
            children: [
              const InboxHeader(),
              Expanded(
                child: Obx(
                  () {
                    final bottomPadding = isJobSeeker ? 104.0 : 24.0;
                    return ListView.separated(
                      padding: EdgeInsets.fromLTRB(24, 20, 24, bottomPadding),
                      itemCount: controller.messages.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final message = controller.messages[index];
                        return MessageCard(
                          name: message['name']!,
                          message: message['message']!,
                          time: message['time']!,
                          avatar: message['avatar']!,
                          isOnline: message['isOnline'] == 'true',
                          unreadCount: int.tryParse(message['unreadCount'] ?? '0') ?? 0,
                          onTap: () => controller.onMessageTap(message['name']!),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
          if (isJobSeeker)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: BottomNavigation(
                currentIndex: 3,
                onHomeTap: () => Get.offNamed(Routes.JOB_SEEKER_HOME),
                onBrowseJobsTap: () => Get.offNamed(Routes.JOB_SEEKER_BROWSE_JOBS),
                onMyJobsTap: () => Get.offNamed(Routes.JOB_SEEKER_MY_JOBS),
                onInboxTap: () {},
                onProfileTap: () => Get.offNamed(Routes.JOB_SEEKER_PROFILE),
              ),
            ),
        ],
      ),
    );
  }
}
