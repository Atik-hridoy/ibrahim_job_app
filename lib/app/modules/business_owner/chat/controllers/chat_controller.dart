import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatController extends GetxController {
  final messageController = TextEditingController();
  final contactName = 'Sarah Johnson'.obs;

  final messages = <Map<String, dynamic>>[
    {
      'message': 'Hi! Thanks for booking my service.',
      'time': '10:30 AM',
      'isMe': false,
    },
    {
      'message': 'Hello! Looking forward to it.',
      'time': '10:32 AM',
      'isMe': true,
    },
    {
      'message': 'What time would work best for you tomorrow?',
      'time': '10:33 AM',
      'isMe': false,
    },
    {
      'message': 'I think 10 AM would be perfect.',
      'time': '10:35 AM',
      'isMe': true,
    },
    {
      'message': 'Perfect! I will be there at 10 AM tomorrow',
      'time': '10:36 AM',
      'isMe': false,
    },
  ].obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments['contactName'] != null) {
      contactName.value = Get.arguments['contactName'];
    }
  }

  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }

  void onSendMessage() {
    if (messageController.text.trim().isEmpty) return;

    messages.add({
      'message': messageController.text.trim(),
      'time': _getCurrentTime(),
      'isMe': true,
    });

    messageController.clear();
  }

  void onAttachFile() {
    Get.snackbar(
      'Attach File',
      'File attachment feature coming soon',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void onAttachImage() {
    Get.snackbar(
      'Attach Image',
      'Image attachment feature coming soon',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  String _getCurrentTime() {
    final now = DateTime.now();
    final hour = now.hour > 12 ? now.hour - 12 : now.hour;
    final minute = now.minute.toString().padLeft(2, '0');
    final period = now.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }
}
