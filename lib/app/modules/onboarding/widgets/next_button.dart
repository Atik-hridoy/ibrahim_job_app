import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/onboarding_controller.dart';

class NextButton extends GetView<OnboardingController> {
  final bool isLastPage;

  const NextButton({
    super.key,
    required this.isLastPage,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: controller.nextPage,
      child: Container(
        width: double.infinity,
        height: 64,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        decoration: ShapeDecoration(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(33554400),
          ),
          shadows: const [
            BoxShadow(
              color: Color(0x19000000),
              blurRadius: 6,
              offset: Offset(0, 4),
              spreadRadius: -4,
            ),
            BoxShadow(
              color: Color(0x19000000),
              blurRadius: 15,
              offset: Offset(0, 10),
              spreadRadius: -3,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: const ShapeDecoration(
                color: Color(0xFF3164E6),
                shape: CircleBorder(),
              ),
              child: const Icon(
                Icons.arrow_forward,
                color: Colors.white,
                size: 24,
              ),
            ),
            Text(
              isLastPage ? 'Get Started' : 'Next',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF3164E6),
                fontSize: 18,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.36,
              ),
            ),
            const SizedBox(width: 48),
          ],
        ),
      ),
    );
  }
}
