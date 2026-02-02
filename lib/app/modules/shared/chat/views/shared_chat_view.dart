import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/shared_chat_controller.dart';
import '../widgets/chat_header.dart';
import '../widgets/message_bubble.dart';
import '../widgets/chat_input.dart';

class SharedChatView extends GetView<SharedChatController> {
  const SharedChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Column(
        children: [
          ChatHeader(contactName: controller.contactName),
          Expanded(
            child: Obx(
              () => ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                itemCount: controller.messages.length,
                itemBuilder: (context, index) {
                  final message = controller.messages[index];
                  return MessageBubble(
                    text: message['text'] as String,
                    isSent: message['isSent'] as bool,
                    time: message['time'] as String,
                  );
                },
              ),
            ),
          ),
          const ChatInput(),
        ],
      ),
    );
  }
}
