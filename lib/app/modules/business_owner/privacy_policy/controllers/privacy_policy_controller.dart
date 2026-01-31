import 'package:get/get.dart';

class PrivacyPolicyController extends GetxController {
  final privacySections = [
    {
      'title': 'Information We Collect',
      'content':
          'We collect information you provide directly to us, including your name, email address, phone number, and payment information. We also collect information about your usage of the app, such as cards sent and received.',
    },
    {
      'title': 'How We Use Your Information',
      'content':
          'We use the information we collect to provide, maintain, and improve our services, process transactions, send you technical notices and support messages, and communicate with you about products, services, and events.',
    },
    {
      'title': 'Data Security',
      'content':
          'We implement appropriate security measures to protect your personal information. All payment data is encrypted using SSL technology. However, no method of transmission over the internet is 100% secure.',
    },
    {
      'title': 'Information Sharing',
      'content':
          'We do not sell, trade, or rent your personal information to third parties. We may share information with service providers who assist us in operating our app, conducting business, or serving users.',
    },
    {
      'title': 'Your Rights',
      'content':
          'You have the right to access, update, or delete your personal information at any time. You can also opt-out of marketing communications and request a copy of your data.',
    },
    {
      'title': 'Intellectual Property',
      'content':
          'All cards, designs, animations, music, and other content provided by Gift Moment are protected by copyright and intellectual property laws. Users may not reproduce, distribute, or create derivative works.',
    },
    {
      'title': 'Data We Collect',
      'content':
          'Refunds for digital card purchases are available within 24 hours of purchase if the card has not been sent. VIP subscriptions can be cancelled anytime, but refunds are not provided for partial months.',
    },
  ];

  void onBack() {
    Get.back();
  }
}
