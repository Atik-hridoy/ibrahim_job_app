import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';

class ProfileStatsCards extends GetView<ProfileController> {
  const ProfileStatsCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: Obx(() => _buildStatCard(
                  '${controller.jobsDone.value}',
                  'JOBS DONE',
                  Icons.work_outline,
                )),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Obx(() => _buildStatCard(
                  '${controller.onTimePercentage.value}%',
                  'ON TIME',
                  Icons.access_time,
                )),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Obx(() => _buildStatCard(
                  '${controller.penalties.value}',
                  'PENALTIES',
                  Icons.warning_amber_outlined,
                )),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String value, String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF155DFC), size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFF101828),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: Color(0xFF717182),
            ),
          ),
        ],
      ),
    );
  }
}
