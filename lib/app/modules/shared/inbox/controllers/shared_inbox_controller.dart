import 'package:get/get.dart';
import '../../../../routes/app_pages.dart';

class SharedInboxController extends GetxController {
  final String userRole;

  SharedInboxController({required this.userRole});

  final messages = <Map<String, String>>[
    {
      'name': 'Sarah Johnson',
      'message': 'I will be there at 10 AM tomorrow',
      'time': '2m ago',
      'avatar': 'assets/images/avetor_image.png',
      'isOnline': 'true',
      'unreadCount': '2',
    },
    {
      'name': 'Michael Chen',
      'message': 'What time works best for you?',
      'time': '1h ago',
      'avatar': 'assets/images/avetor_image.png',
      'isOnline': 'true',
      'unreadCount': '0',
    },
    {
      'name': 'Emma Williams',
      'message': 'I have some great ideas for your project',
      'time': '3h ago',
      'avatar': 'assets/images/avetor_image.png',
      'isOnline': 'false',
      'unreadCount': '1',
    },
    {
      'name': 'James Rodriguez',
      'message': 'Thank you so much',
      'time': '1d ago',
      'avatar': 'assets/images/avetor_image.png',
      'isOnline': 'false',
      'unreadCount': '0',
    },
    {
      'name': 'Devon Lane',
      'message': 'What time would work for you?',
      'time': '1d ago',
      'avatar': 'assets/images/avetor_image.png',
      'isOnline': 'false',
      'unreadCount': '0',
    },
    {
      'name': 'Savannah Nguyen',
      'message': 'Perfect! I will be there at 10 AM tomorrow',
      'time': '1d ago',
      'avatar': 'assets/images/avetor_image.png',
      'isOnline': 'false',
      'unreadCount': '0',
    },
  ].obs;

  void onMessageTap(String name) {
    Get.toNamed(Routes.SHARED_CHAT, arguments: {
      'contactName': name,
      'userRole': userRole,
    });
  }
}
