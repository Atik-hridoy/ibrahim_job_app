import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/inbox_controller.dart';
import '../../../shared/inbox/views/shared_inbox_view.dart';

class InboxView extends GetView<InboxController> {
  const InboxView({super.key});

  @override
  Widget build(BuildContext context) {
    // Show shared inbox directly without navigation
    return const SharedInboxView();
  }
}
