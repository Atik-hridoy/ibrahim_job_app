import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/job_completion_controller.dart';

class JobCompletionView extends GetView<JobCompletionController> {
  const JobCompletionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              // Success Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(21),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0FDF4),
                  border: Border.all(
                    width: 1.24,
                    color: const Color(0xFFB8F7CF),
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    // Success Icon
                    Container(
                      width: 48,
                      height: 48,
                      decoration: const BoxDecoration(
                        color: Color(0xFF10B981),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Title
                    const Text(
                      'Job Completed!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF0D532B),
                        fontSize: 18,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                        height: 1.56,
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Work Duration
                    Obx(
                      () => Text(
                        'Worked for ${controller.workDuration}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFF008235),
                          fontSize: 14,
                          fontFamily: 'Arial',
                          fontWeight: FontWeight.w400,
                          height: 1.43,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Payment Amount
                    Obx(
                      () => Text(
                        controller.payment.value,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFF0D532B),
                          fontSize: 24,
                          fontFamily: 'Arial',
                          fontWeight: FontWeight.w700,
                          height: 1.33,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Wallet Message
                    const Text(
                      'Added to your wallet',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF00A63D),
                        fontSize: 12,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w400,
                        height: 1.33,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Back to Home Button
              InkWell(
                onTap: controller.backToHome,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: double.infinity,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFF3164E6),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0xFFBDDAFF),
                        blurRadius: 6,
                        offset: Offset(0, 4),
                        spreadRadius: -4,
                      ),
                      BoxShadow(
                        color: Color(0xFFBDDAFF),
                        blurRadius: 15,
                        offset: Offset(0, 10),
                        spreadRadius: -3,
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text(
                      'Back to Home',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                        height: 1.50,
                      ),
                    ),
                  ),
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
