import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SupportChatController extends GetxController {
  final messageController = TextEditingController();
  
  final messages = <Map<String, dynamic>>[
    {
      'id': 1,
      'text': 'Hello! I\'m your Xtra support admin. How can I help you today?',
      'isMe': false,
      'time': '10:30 AM',
    },
    {
      'id': 2,
      'text': 'Hi! I have a question about my payment.',
      'isMe': true,
      'time': '10:32 AM',
    },
    {
      'id': 3,
      'text': 'I\'d be happy to help you with that. Can you provide more details about the payment issue?',
      'isMe': false,
      'time': '10:33 AM',
    },
  ].obs;

  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }

  void onSendMessage() {
    if (messageController.text.trim().isEmpty) return;

    messages.add({
      'id': messages.length + 1,
      'text': messageController.text,
      'isMe': true,
      'time': _getCurrentTime(),
    });

    messageController.clear();
  }

  void onAttachment() {
    Get.snackbar(
      'Attachment',
      'Attachment functionality',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void onImage() {
    Get.snackbar(
      'Image',
      'Image picker functionality',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void onBack() {
    Get.back();
  }

  String _getCurrentTime() {
    final now = DateTime.now();
    final hour = now.hour > 12 ? now.hour - 12 : now.hour;
    final minute = now.minute.toString().padLeft(2, '0');
    final period = now.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }
}
