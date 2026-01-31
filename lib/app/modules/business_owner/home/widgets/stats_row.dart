import 'package:flutter/material.dart';

class StatsRow extends StatelessWidget {
  final int activeJobs;
  final double totalSpent;
  final double rating;
  final VoidCallback? onRatingTap;

  const StatsRow({
    super.key,
    required this.activeJobs,
    required this.totalSpent,
    required this.rating,
    this.onRatingTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildStatCard(
          icon: Icons.work_outline,
          label: 'Active Jobs',
          value: '$activeJobs',
        ),
        _buildStatCard(
          icon: Icons.attach_money,
          label: 'Total Spent',
          value: '\${totalSpent.toStringAsFixed(0)}',
        ),
        GestureDetector(
          onTap: onRatingTap,
          child: _buildStatCard(
            icon: Icons.star_outline,
            label: 'Rating',
            value: rating.toStringAsFixed(1),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      width: 117,
      height: 80,
      decoration: ShapeDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        shape: RoundedRectangleBorder(
          side: const BorderSide(
            width: 1.24,
            color: Color(0x33FFFEFE),
          ),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: Colors.white,
                size: 14,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFFDAEAFE),
                    fontSize: 11,
                    fontFamily: 'Arial',
                    fontWeight: FontWeight.w400,
                    height: 1.2,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontFamily: 'Arial',
              fontWeight: FontWeight.w700,
              height: 1.0,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
