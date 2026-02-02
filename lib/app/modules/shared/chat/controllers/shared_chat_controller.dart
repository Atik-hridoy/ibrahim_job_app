import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SharedChatController extends GetxController {
  final String contactName;
  final String userRole;
  final messageController = TextEditingController();
  
  SharedChatController({
    required this.contactName,
    required this.userRole,
  });

  final messages = <Map<String, dynamic>>[
    {
      'text': 'Hi! I saw your job posting for Event Waiter',
      'isSent': false,
      'time': '10:30 AM',
    },
    {
      'text': 'Hello! Yes, are you interested?',
      'isSent': true,
      'time': '10:32 AM',
    },
    {
      'text': 'Yes, I have 3 years of experience in catering',
      'isSent': false,
      'time': '10:33 AM',
    },
    {
      'text': 'Great! Can you work this Saturday from 6 PM to 10 PM?',
      'isSent': true,
      'time': '10:35 AM',
    },
    {
      'text': 'Yes, that works perfectly for me!',
      'isSent': false,
      'time': '10:36 AM',
    },
  ].obs;

  void sendMessage() {
    if (messageController.text.trim().isEmpty) return;
    
    messages.add({
      'text': messageController.text.trim(),
      'isSent': true,
      'time': 'Just now',
    });
    
    messageController.clear();
  }

  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }
}
