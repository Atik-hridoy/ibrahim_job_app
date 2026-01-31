import 'package:flutter/material.dart';
import '../controllers/work_details_controller.dart';

class OverviewTab extends StatelessWidget {
  final WorkDetailsController controller;

  const OverviewTab({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Main Info Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(width: 1.24, color: const Color(0xFFF2F4F6)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x19000000),
                blurRadius: 2,
                offset: Offset(0, 1),
                spreadRadius: -1,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                controller.workData['title'],
                style: const TextStyle(
                  color: Color(0xFF101727),
                  fontSize: 16,
                  fontFamily: 'Arial',
                  fontWeight: FontWeight.w700,
                  height: 1.50,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFDBEAFE),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Text(
                      controller.workData['category'],
                      style: const TextStyle(
                        color: Color(0xFF1447E6),
                        fontSize: 12,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                        height: 1.50,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.access_time,
                          size: 16, color: Color(0xFF4A5565)),
                      const SizedBox(width: 4),
                      Text(
                        controller.workData['postedTime'],
                        style: const TextStyle(
                          color: Color(0xFF4A5565),
                          fontSize: 12,
                          fontFamily: 'Arial',
                          fontWeight: FontWeight.w400,
                          height: 1.50,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.people_outline,
                          size: 16, color: Color(0xFF4A5565)),
                      const SizedBox(width: 4),
                      Text(
                        controller.workData['workersNeeded'],
                        style: const TextStyle(
                          color: Color(0xFF4A5565),
                          fontSize: 12,
                          fontFamily: 'Arial',
                          fontWeight: FontWeight.w400,
                          height: 1.50,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Date & Payment Row
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEFF6FF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.calendar_today,
                                  size: 16, color: Color(0xFF101828)),
                              const SizedBox(width: 8),
                              const Text(
                                'Date & Time',
                                style: TextStyle(
                                  color: Color(0xFF101828),
                                  fontSize: 12,
                                  fontFamily: 'Arial',
                                  fontWeight: FontWeight.w700,
                                  height: 1.50,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            controller.workData['date'],
                            style: const TextStyle(
                              color: Color(0xFF4A5565),
                              fontSize: 14,
                              fontFamily: 'Arial',
                              fontWeight: FontWeight.w700,
                              height: 1.50,
                            ),
                          ),
                          Text(
                            controller.workData['time'],
                            style: const TextStyle(
                              color: Color(0xFF4A5565),
                              fontSize: 12,
                              fontFamily: 'Arial',
                              fontWeight: FontWeight.w400,
                              height: 1.50,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEFF6FF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.attach_money,
                                  size: 16, color: Color(0xFF101828)),
                              const SizedBox(width: 8),
                              const Text(
                                'Payment',
                                style: TextStyle(
                                  color: Color(0xFF101828),
                                  fontSize: 12,
                                  fontFamily: 'Arial',
                                  fontWeight: FontWeight.w700,
                                  height: 1.50,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            controller.workData['payment'],
                            style: const TextStyle(
                              color: Color(0xFF4A5565),
                              fontSize: 14,
                              fontFamily: 'Arial',
                              fontWeight: FontWeight.w700,
                              height: 1.50,
                            ),
                          ),
                          Text(
                            controller.workData['paymentNote'],
                            style: const TextStyle(
                              color: Color(0xFF4A5565),
                              fontSize: 12,
                              fontFamily: 'Arial',
                              fontWeight: FontWeight.w400,
                              height: 1.50,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Location
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined,
                          size: 16, color: Color(0xFF101828)),
                      const SizedBox(width: 8),
                      const Text(
                        'Location',
                        style: TextStyle(
                          color: Color(0xFF101828),
                          fontSize: 16,
                          fontFamily: 'Arial',
                          fontWeight: FontWeight.w700,
                          height: 1.50,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    controller.workData['location'],
                    style: const TextStyle(
                      color: Color(0xFF101828),
                      fontSize: 14,
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.w400,
                      height: 1.50,
                    ),
                  ),
                  Text(
                    controller.workData['address'],
                    style: const TextStyle(
                      color: Color(0xFF4A5565),
                      fontSize: 14,
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.w400,
                      height: 1.50,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Budget Breakdown
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.account_balance_wallet_outlined,
                          size: 16, color: Color(0xFF101828)),
                      const SizedBox(width: 8),
                      const Text(
                        'Budget Breakdown',
                        style: TextStyle(
                          color: Color(0xFF101828),
                          fontSize: 16,
                          fontFamily: 'Arial',
                          fontWeight: FontWeight.w700,
                          height: 1.50,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFF6FF),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Rate per worker:',
                              style: TextStyle(
                                color: Color(0xFF495565),
                                fontSize: 14,
                                fontFamily: 'Arial',
                                fontWeight: FontWeight.w400,
                                height: 1.50,
                              ),
                            ),
                            Text(
                              controller.workData['ratePerWorker'],
                              style: const TextStyle(
                                color: Color(0xFF101828),
                                fontSize: 14,
                                fontFamily: 'Arial',
                                fontWeight: FontWeight.w700,
                                height: 1.50,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Workers hired:',
                              style: TextStyle(
                                color: Color(0xFF495565),
                                fontSize: 14,
                                fontFamily: 'Arial',
                                fontWeight: FontWeight.w400,
                                height: 1.50,
                              ),
                            ),
                            Text(
                              controller.workData['workersHired'],
                              style: const TextStyle(
                                color: Color(0xFF101828),
                                fontSize: 14,
                                fontFamily: 'Arial',
                                fontWeight: FontWeight.w700,
                                height: 1.50,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          decoration: const BoxDecoration(
                            border: Border(
                              top: BorderSide(
                                  width: 1.24, color: Color(0x353164E6)),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Total Budget:',
                                style: TextStyle(
                                  color: Color(0xFF101828),
                                  fontSize: 14,
                                  fontFamily: 'Arial',
                                  fontWeight: FontWeight.w700,
                                  height: 1.50,
                                ),
                              ),
                              Text(
                                controller.workData['totalBudget'],
                                style: const TextStyle(
                                  color: Color(0xFF3164E6),
                                  fontSize: 18,
                                  fontFamily: 'Arial',
                                  fontWeight: FontWeight.w700,
                                  height: 1.50,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Job Description
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(width: 1.24, color: const Color(0xFFF2F4F6)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x19000000),
                blurRadius: 2,
                offset: Offset(0, 1),
                spreadRadius: -1,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 6,
                    height: 20,
                    decoration: BoxDecoration(
                      color: const Color(0xFF3164E6),
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Job Description',
                    style: TextStyle(
                      color: Color(0xFF101727),
                      fontSize: 16,
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.w700,
                      height: 1.50,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                controller.workData['description'],
                style: const TextStyle(
                  color: Color(0xFF495565),
                  fontSize: 14,
                  fontFamily: 'Arial',
                  fontWeight: FontWeight.w400,
                  height: 1.63,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Requirements
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(width: 1.24, color: const Color(0xFFF2F4F6)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x19000000),
                blurRadius: 2,
                offset: Offset(0, 1),
                spreadRadius: -1,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 6,
                    height: 20,
                    decoration: BoxDecoration(
                      color: const Color(0xFF3164E6),
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Requirements',
                    style: TextStyle(
                      color: Color(0xFF101727),
                      fontSize: 16,
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.w700,
                      height: 1.50,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ...List.generate(
                controller.workData['requirements'].length,
                (index) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: const BoxDecoration(
                          color: Color(0xFFF0FDF4),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check,
                          size: 12,
                          color: Color(0xFF22C55E),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          controller.workData['requirements'][index],
                          style: const TextStyle(
                            color: Color(0xFF495565),
                            fontSize: 14,
                            fontFamily: 'Arial',
                            fontWeight: FontWeight.w400,
                            height: 1.43,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
