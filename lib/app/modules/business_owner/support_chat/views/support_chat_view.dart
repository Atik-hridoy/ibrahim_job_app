import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/support_chat_controller.dart';
import '../widgets/support_chat_header.dart';
import '../widgets/message_bubble.dart';
import '../widgets/chat_input.dart';

class SupportChatView extends GetView<SupportChatController> {
  const SupportChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: Column(
          children: [
            const SupportChatHeader(),
            Expanded(
              child: Obx(() => ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: controller.messages.length,
                    itemBuilder: (context, index) {
                      final message = controller.messages[index];
                      return MessageBubble(
                        text: message['text'],
                        isMe: message['isMe'],
                        time: message['time'],
                      );
                    },
                  )),
            ),
            const ChatInput(),
          ],
        ),
      ),
    );
  }
}
