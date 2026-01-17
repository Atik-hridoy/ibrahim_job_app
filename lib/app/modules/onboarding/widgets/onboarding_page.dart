import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/onboarding_model.dart';
import '../controllers/onboarding_controller.dart';
import 'page_indicator.dart';
import 'next_button.dart';

class OnboardingPage extends GetView<OnboardingController> {
  final OnboardingData data;
  final int currentIndex;
  final int totalPages;

  const OnboardingPage({
    super.key,
    required this.data,
    required this.currentIndex,
    required this.totalPages,
  });

  @override
  Widget build(BuildContext context) {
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
                    Colors.black.withOpacity(0.9),
                    Colors.black,
                    Colors.black.withOpacity(0),
                  ],
                ),
              ),
            ),
          ),
          // Content
          Positioned(
            left: 32,
            right: 32,
            top: 541,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PageIndicator(
                  currentIndex: currentIndex,
                  totalPages: totalPages,
                ),
                const SizedBox(height: 24),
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
                const SizedBox(height: 24),
                NextButton(
                  isLastPage: currentIndex == totalPages - 1,
                ),
              ],
            ),
          ),
          // Bottom indicator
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
