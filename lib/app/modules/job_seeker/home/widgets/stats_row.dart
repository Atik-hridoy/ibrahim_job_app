import 'package:flutter/material.dart';

class StatsRow extends StatelessWidget {
  final VoidCallback? onEarningsTap;
  final VoidCallback? onJobsCompletedTap;
  final String todayEarnings;
  final String totalJobsCompleted;

  const StatsRow({
    super.key,
    this.onEarningsTap,
    this.onJobsCompletedTap,
    this.todayEarnings = '0.00',
    this.totalJobsCompleted = '0',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: onEarningsTap,
              child: Container(
                height: 132,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFF2F4F6), width: 1),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0x19000000),
                      blurRadius: 6,
                      offset: const Offset(0, 4),
                      spreadRadius: -4,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1st row: icon
                    const _StatIcon(icon: Icons.attach_money),
                    const SizedBox(height: 6),
                    // 2nd row: label
                    const Text(
                      "Today's Earnings",
                      style: TextStyle(
                        color: Color(0xFF4A5565),
                        fontSize: 14,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w400,
                        height: 1.50,
                      ),
                    ),
                    // 3rd row: amount
                    Text(
                      '\$$todayEarnings',
                      style: const TextStyle(
                        color: Color(0xFF101828),
                        fontSize: 24,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                        height: 1.20,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GestureDetector(
              onTap: onJobsCompletedTap,
              child: Container(
                height: 132,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFF2F4F6), width: 1),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0x19000000),
                      blurRadius: 6,
                      offset: const Offset(0, 4),
                      spreadRadius: -4,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1st row: icon
                    const _StatIcon(icon: Icons.badge_outlined),
                    const SizedBox(height: 6),
                    // 2nd row: label
                    const Text(
                      'Job Completed',
                      style: TextStyle(
                        color: Color(0xFF4A5565),
                        fontSize: 14,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w400,
                        height: 1.50,
                      ),
                    ),
                    // 3rd row: amount
                    Text(
                      totalJobsCompleted,
                      style: const TextStyle(
                        color: Color(0xFF101828),
                        fontSize: 24,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                        height: 1.20,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatIcon extends StatelessWidget {
  final IconData icon;

  const _StatIcon({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: const Color(0xFF3164E6).withOpacity(0.10),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Icon(
          icon,
          size: 16,
          color: const Color(0xFF3164E6),
        ),
      ),
    );
  }
}
