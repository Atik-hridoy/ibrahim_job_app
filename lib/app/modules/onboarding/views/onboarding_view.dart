import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/onboarding_controller.dart';
import '../widgets/page_indicator.dart';
import '../widgets/next_button.dart';
import '../widgets/skip_button.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // PageView for background images and text
          PageView.builder(
            controller: controller.pageController,
            onPageChanged: controller.onPageChanged,
            itemCount: controller.pages.length,
            itemBuilder: (context, index) {
              final data = controller.pages[index];
              return Container(
                width: double.infinity,
                height: double.infinity,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(data.imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    // Gradient overlay
                    Positioned(
                      left: 0,
                      top: 348,
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        height: 584,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: const Alignment(0.00, 1.00),
                            end: const Alignment(0, -1),
                            colors: [
                              Colors.black.withValues(alpha: 0.9),
                              Colors.black,
                              Colors.black.withValues(alpha: 0),
                            ],
                          ),
                        ),
                      ),
                    ),
                    // Text content
                    Positioned(
                      left: 32,
                      right: 32,
                      top: 589,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            data.description,
                            style: const TextStyle(
                              color: Color(0xFFF1F1F1),
                              fontSize: 18,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          // Skip button - top right
          Positioned(
            top: 60,
            right: 32,
            child: Obx(
              () => controller.currentPage.value < controller.pages.length - 1
                  ? const SkipButton()
                  : const SizedBox.shrink(),
            ),
          ),
          // Fixed page indicator
          Positioned(
            left: 32,
            top: 541,
            child: Obx(
              () => PageIndicator(
                currentIndex: controller.currentPage.value,
                totalPages: controller.pages.length,
              ),
            ),
          ),
          // Fixed next button
          Positioned(
            left: 32,
            right: 32,
            top: 789,
            child: Obx(
              () => NextButton(
                isLastPage:
                    controller.currentPage.value == controller.pages.length - 1,
              ),
            ),
          ),
          // Bottom indicator bar
          Positioned(
            left: 0,
            right: 0,
            bottom: 8,
            child: Center(
              child: Container(
                width: 134,
                height: 5,
                decoration: ShapeDecoration(
                  color: const Color(0xFFF1F1F1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
