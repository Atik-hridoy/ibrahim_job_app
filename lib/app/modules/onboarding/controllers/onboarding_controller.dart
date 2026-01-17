import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';
import '../../../data/models/onboarding_model.dart';

class OnboardingController extends GetxController {
  final currentPage = 0.obs;
  final pageController = PageController();

  final List<OnboardingData> pages = [
    OnboardingData(
      title: 'Find Daily Work,\nGet Paid Instantly',
      description:
          'Connect with local businesses needing extra hands. From events to construction, find work that fits your schedule.',
      imageUrl: 'https://picsum.photos/430/932?random=1',
    ),
    OnboardingData(
      title: 'Work On Your\nOwn Schedule',
      description:
          'Choose when and where you want to work. Accept jobs that match your availability and skills.',
      imageUrl: 'https://picsum.photos/430/932?random=2',
    ),
    OnboardingData(
      title: 'Get Paid\nSecurely & Fast',
      description:
          'Receive payments directly to your account. Track your earnings and manage your finances easily.',
      imageUrl: 'https://picsum.photos/430/932?random=3',
    ),
    OnboardingData(
      title: 'Build Your\nReputation',
      description:
          'Earn ratings and reviews from employers. Build a strong profile to get more opportunities.',
      imageUrl: 'https://picsum.photos/430/932?random=4',
    ),
  ];


  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void nextPage() {
    if (currentPage.value < pages.length - 1) {
      currentPage.value++;
      pageController.animateToPage(
        currentPage.value,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      completeOnboarding();
    }
  }

  void skipOnboarding() {
    completeOnboarding();
  }

  void completeOnboarding() {
    Get.offAllNamed(Routes.AUTH);
  }

  void onPageChanged(int index) {
    currentPage.value = index;
  }
}
