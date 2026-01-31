import 'package:get/get.dart';
import '../../../../routes/app_pages.dart';

class InboxController extends GetxController {
  final messages = <Map<String, String>>[
    {
      'name': 'Sarah Johnson',
      'message': 'I will be there at 10 AM tomorrow',
      'time': '2m ago',
      'avatar': 'https://placehold.co/56x56',
      'isOnline': 'true',
      'unreadCount': '2',
    },
    {
      'name': 'Michael Chen',
      'message': 'What time works best for you?',
      'time': '1h ago',
      'avatar': 'https://placehold.co/56x56',
      'isOnline': 'true',
      'unreadCount': '0',
    },
    {
      'name': 'Emma Williams',
      'message': 'I have some great ideas for your living room',
      'time': '3h ago',
      'avatar': 'https://placehold.co/56x56',
      'isOnline': 'false',
      'unreadCount': '1',
    },
    {
      'name': 'James Rodriguez',
      'message': 'Thank you so much',
      'time': '1d ago',
      'avatar': 'https://placehold.co/56x56',
      'isOnline': 'false',
      'unreadCount': '0',
    },
    {
      'name': 'Devon Lane',
      'message': 'What time would work wait',
      'time': '1d ago',
      'avatar': 'https://placehold.co/56x56',
      'isOnline': 'false',
      'unreadCount': '0',
    },
    {
      'name': 'Savannah Nguyen',
      'message': 'Perfect! I will be there at 10 AM tomorrow',
      'time': '1d ago',
      'avatar': 'https://placehold.co/56x56',
      'isOnline': 'false',
      'unreadCount': '0',
    },
  ].obs;

  void onMessageTap(String name) {
    Get.toNamed(Routes.BUSINESS_OWNER_CHAT, arguments: {'contactName': name});
  }
}
