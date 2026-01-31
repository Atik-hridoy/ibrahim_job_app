import 'package:get/get.dart';

class ReviewsController extends GetxController {
  final averageRating = 4.7.obs;
  final totalReviews = 4.obs;
  final selectedFilter = 'All Reviews'.obs;

  final ratingDistribution = {
    5: 0.75,
    4: 0.15,
    3: 0.05,
    2: 0.03,
    1: 0.02,
  };

  final reviews = [
    {
      'name': 'Sarah Johnson',
      'date': 'Dec 12, 2025',
      'category': 'Event Waiter',
      'rating': 5.0,
      'comment':
          '"Great experience working with this venue. Clear instructions and timely payment. Would definitely work here again!"',
      'avatar': 'assets/images/avetor_image.png',
    },
    {
      'name': 'Michael Chen',
      'date': 'Dec 10, 2025',
      'category': 'Security Guard',
      'rating': 4.0,
      'comment':
          '"Good shift overall, but the break room was a bit crowded. Management was supportive though."',
      'avatar': 'assets/images/avetor_image.png',
    },
    {
      'name': 'Emma Rodriguez',
      'date': 'Nov 28, 2025',
      'category': 'Private Nurse',
      'rating': 5.0,
      'comment':
          '"Excellent environment. The family was very welcoming and the patient was easy to care for."',
      'avatar': 'assets/images/avetor_image.png',
    },
    {
      'name': 'David Kim',
      'date': 'Nov 15, 2025',
      'category': 'Dishwasher',
      'rating': 3.0,
      'comment': '"Very busy shift. Hard to keep up with the pace, but paid well."',
      'avatar': 'assets/images/avetor_image.png',
    },
  ];

  void setFilter(String filter) {
    selectedFilter.value = filter;
  }

  void onBack() {
    Get.back();
  }
}
