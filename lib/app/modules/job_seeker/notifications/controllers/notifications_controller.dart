import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationsController extends GetxController {
  final notifications = <NotificationItem>[
    NotificationItem(
      id: '1',
      title: 'Application Approved',
      message: 'Your application for Event Waiter at Grand Hotel was approved.',
      time: '2m ago',
      iconColor: const Color(0xFFF0FDF4),
      isRead: false,
    ),
    NotificationItem(
      id: '2',
      title: 'New Message',
      message: 'Sarah from Grand Hotel sent you a message about tonight\'s shift.',
      time: '1h ago',
      iconColor: const Color(0xFFEFF6FF),
      isRead: false,
    ),
    NotificationItem(
      id: '3',
      title: 'Payment Received',
      message: 'You received \$60.00 for your shift at City Cafe.',
      time: '5h ago',
      iconColor: const Color(0xFFECFDF5),
      isRead: true,
    ),
    NotificationItem(
      id: '4',
      title: 'Shift Reminder',
      message: 'Upcoming shift: Dishwasher at 6:00 PM tomorrow.',
      time: '1d ago',
      iconColor: const Color(0xFFFFF7ED),
      isRead: true,
    ),
    NotificationItem(
      id: '5',
      title: 'New Job Match',
      message: 'A new Security Guard position matches your preferences.',
      time: '2d ago',
      iconColor: const Color(0xFFFAF5FF),
      isRead: true,
    ),
  ].obs;
}

class NotificationItem {
  final String id;
  final String title;
  final String message;
  final String time;
  final Color iconColor;
  final bool isRead;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    required this.iconColor,
    required this.isRead,
  });
}
