import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/post_job_controller.dart';

class ActionButtons extends StatelessWidget {
  final PostJobController controller;

  const ActionButtons({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Column(
          children: [
            Container(
              width: double.infinity,
              height: 60,
              decoration: BoxDecoration(
                color: const Color(0xFF3164E6),
                borderRadius: BorderRadius.circular(16),
              ),
              child: TextButton(
                onPressed: controller.postJob,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.check_circle_outline,
                        color: Colors.white, size: 24),
                    const SizedBox(width: 8),
                    Text(
                      controller.isEditMode.value
                          ? 'Update Job Post'
                          : 'Post Job',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(width: 1, color: const Color(0xFF3164E6)),
              ),
              child: TextButton(
                onPressed: controller.saveAsDraft,
                child: const Text(
                  'Save as Draft',
                  style: TextStyle(
                    color: Color(0xFF101828),
                    fontSize: 18,
                    fontFamily: 'Arial',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ));
  }
}
