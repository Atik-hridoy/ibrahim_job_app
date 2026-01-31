import 'package:flutter/material.dart';
import '../controllers/work_details_controller.dart';

class WorkersTab extends StatelessWidget {
  final WorkDetailsController controller;

  const WorkersTab({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Progress Card
        Container(
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            color: const Color(0xFFF0FDF4),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(width: 1.24, color: const Color(0xFFB8F7CF)),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  const Icon(Icons.people, size: 20, color: Color(0xFF0D532B)),
                  const SizedBox(width: 8),
                  const Text(
                    '3 of 5 Workers have arrived',
                    style: TextStyle(
                      color: Color(0xFF0D532B),
                      fontSize: 16,
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.w700,
                      height: 1.50,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: LinearProgressIndicator(
                  value: 0.6,
                  minHeight: 8,
                  backgroundColor: Colors.white,
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(Color(0xFF00C950)),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 19),

        // Workers List
        ...List.generate(
          controller.workers.length,
          (index) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _buildWorkerCard(controller.workers[index]),
          ),
        ),
      ],
    );
  }

  Widget _buildWorkerCard(Map<String, dynamic> worker) {
    return GestureDetector(
      onTap: () => controller.onWorkerTap(worker),
      child: Container(
        padding: const EdgeInsets.all(1.24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(width: 1.24, color: const Color(0xFFE5E7EB)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Avatar
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: AssetImage(worker['avatar']),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 19),

              // Worker Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      worker['name'],
                      style: const TextStyle(
                        color: Color(0xFF101828),
                        fontSize: 16,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                        height: 1.50,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.star,
                            size: 12, color: Color(0xFFFFC107)),
                        const SizedBox(width: 4),
                        Text(
                          worker['rating'],
                          style: const TextStyle(
                            color: Color(0xFF4A5565),
                            fontSize: 12,
                            fontFamily: 'Arial',
                            fontWeight: FontWeight.w700,
                            height: 1.50,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          '•',
                          style: TextStyle(
                            color: Color(0xFF4A5565),
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          worker['jobsCompleted'],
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
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 5, vertical: 3),
                          decoration: BoxDecoration(
                            color: worker['statusBg'],
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            worker['status'],
                            style: TextStyle(
                              color: worker['statusColor'],
                              fontSize: 10,
                              fontFamily: 'Arial',
                              fontWeight: FontWeight.w400,
                              height: 1.50,
                            ),
                          ),
                        ),
                        if (worker['hasCheckInTime']) ...[
                          const SizedBox(width: 8),
                          const Icon(Icons.access_time,
                              size: 16, color: Color(0xFF4A5565)),
                          const SizedBox(width: 4),
                          Text(
                            worker['checkInTime'],
                            style: const TextStyle(
                              color: Color(0xFF4A5565),
                              fontSize: 14,
                              fontFamily: 'Arial',
                              fontWeight: FontWeight.w400,
                              height: 1.50,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),

              // Arrow Icon
              const Icon(Icons.chevron_right,
                  size: 20, color: Color(0xFF9CA3AF)),
            ],
          ),
        ),
      ),
    );
  }
}
