import 'package:flutter/material.dart';
import '../controllers/post_job_controller.dart';

class ActionButtons extends StatelessWidget {
  final PostJobController controller;

  const ActionButtons({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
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
                Icon(Icons.check_circle_outline, color: Colors.white, size: 24),
                const SizedBox(width: 8),
                const Text(
                  'Post Job',
                  style: TextStyle(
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
    );
  }
}
