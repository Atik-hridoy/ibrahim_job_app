import 'package:get/get.dart';

class TermsConditionsController extends GetxController {
  final termsSections = [
    {
      'title': 'Acceptance of Terms',
      'content':
          'By accessing and using Gift Moment, you accept and agree to be bound by the terms and provision of this agreement. If you do not agree to abide by the above, please do not use this service.',
    },
    {
      'title': 'Use License',
      'content':
          'Permission is granted to temporarily download one copy of Gift Moment for personal, non-commercial transitory viewing only. This is the grant of a license, not a transfer of title.',
    },
    {
      'title': 'Subscription & Payments',
      'content':
          'VIP subscriptions are billed monthly at €4.99. Premium cards and VIP videos are one-time purchases. All payments are processed securely. Subscriptions auto-renew unless canceled 24 hours before the renewal date.',
    },
    {
      'title': 'User Accounts',
      'content':
          'You are responsible for maintaining the confidentiality of your account and password. You agree to accept responsibility for all activities that occur under your account or password.',
    },
    {
      'title': 'Content Guidelines',
      'content':
          'Users must not send cards containing offensive, abusive, or illegal content. Gift Moment reserves the right to remove any content that violates these terms and suspend or terminate accounts.',
    },
    {
      'title': 'Intellectual Property',
      'content':
          'All cards, designs, animations, music, and other content provided by Gift Moment are protected by copyright and intellectual property laws. Users may not reproduce, distribute, or create derivative works.',
    },
    {
      'title': 'Refund Policy',
      'content':
          'Refunds for digital card purchases are available within 24 hours of purchase if the card has not been sent. VIP subscriptions can be cancelled anytime, but refunds are not provided for partial months.',
    },
    {
      'title': 'Service Modifications',
      'content':
          'Gift Moment reserves the right to modify or discontinue the service at any time, with or without notice. We shall not be liable to you or any third party for any modification or discontinuation.',
    },
  ];

  void onBack() {
    Get.back();
  }
}
