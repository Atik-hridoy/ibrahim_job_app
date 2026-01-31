import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/work_details_controller.dart';

class AttendanceTab extends StatelessWidget {
  final WorkDetailsController controller;

  const AttendanceTab({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Alert Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(width: 1, color: const Color(0xFFD4B1B4)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with badge
                  Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF6900).withOpacity(0.82),
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Text(
                            '1',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontFamily: 'Arial',
                              fontWeight: FontWeight.w700,
                              height: 1.43,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Workers at Door - Verify Now!',
                          style: TextStyle(
                            color: Color(0xFF101828),
                            fontSize: 18,
                            fontFamily: 'Arial',
                            fontWeight: FontWeight.w700,
                            height: 1.56,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Warning Banner
                  Container(
                    padding: const EdgeInsets.all(13),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF7ED),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                          width: 1.24, color: const Color(0xFFFFD6A7)),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '🔐 Physical Verification Required:',
                          style: TextStyle(
                            color: Color(0xFF7E2A0B),
                            fontSize: 14,
                            fontFamily: 'Arial',
                            fontWeight: FontWeight.w700,
                            height: 1.50,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Workers have checked in digitally. Verify they are physically present before approving.',
                          style: TextStyle(
                            color: Color(0xFF7E2A0B),
                            fontSize: 12,
                            fontFamily: 'Arial',
                            fontWeight: FontWeight.w400,
                            height: 1.50,
                            letterSpacing: -0.12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Pending Workers List
                  ...List.generate(
                    controller.pendingVerification.length,
                    (index) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _buildPendingWorkerCard(
                          controller.pendingVerification[index]),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ));
  }

  Widget _buildPendingWorkerCard(Map<String, dynamic> worker) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7ED),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(width: 1.24, color: const Color(0xFFFFB869)),
      ),
      child: Column(
        children: [
          // Worker Info
          Row(
            children: [
              // Avatar
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: AssetImage(worker['avatar']),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      worker['name'],
                      style: const TextStyle(
                        color: Color(0xFF101727),
                        fontSize: 16,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                        height: 1.50,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star,
                            size: 14, color: Color(0xFFFFC107)),
                        const SizedBox(width: 4),
                        Text(
                          '${worker['rating']} (${worker['jobsCompleted']})',
                          style: const TextStyle(
                            color: Color(0xFF4A5565),
                            fontSize: 12,
                            fontFamily: 'Arial',
                            fontWeight: FontWeight.w400,
                            height: 1.50,
                            letterSpacing: -0.12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.access_time,
                            size: 14, color: Color(0xFF4A5565)),
                        const SizedBox(width: 8),
                        Text(
                          worker['checkInTime'],
                          style: const TextStyle(
                            color: Color(0xFF4A5565),
                            fontSize: 14,
                            fontFamily: 'Arial',
                            fontWeight: FontWeight.w400,
                            height: 1.43,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Action Buttons
          Row(
            children: [
              // Reject Button
              Expanded(
                child: GestureDetector(
                  onTap: () => controller.rejectWorker(worker),
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          width: 1.24, color: const Color(0xFFFFA1A2)),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.close, size: 20, color: Color(0xFFC10007)),
                        SizedBox(width: 8),
                        Text(
                          'Reject',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFFC10007),
                            fontSize: 14,
                            fontFamily: 'Arial',
                            fontWeight: FontWeight.w400,
                            height: 1.50,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Approve Button
              Expanded(
                child: GestureDetector(
                  onTap: () => controller.approveWorker(worker),
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFF00A63D),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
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
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.check_circle_outline,
                            size: 20, color: Colors.white),
                        SizedBox(width: 8),
                        Text(
                          'Approve',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontFamily: 'Arial',
                            fontWeight: FontWeight.w700,
                            height: 1.50,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
