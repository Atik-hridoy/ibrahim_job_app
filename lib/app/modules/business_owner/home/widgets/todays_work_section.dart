import 'package:flutter/material.dart';
import 'work_item_card.dart';

class TodaysWorkSection extends StatelessWidget {
  final List<Map<String, dynamic>> workList;
  final VoidCallback onViewAll;

  const TodaysWorkSection({
    super.key,
    required this.workList,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Today's Work",
              style: TextStyle(
                color: Color(0xFF101727),
                fontSize: 16,
                fontFamily: 'Arial',
                fontWeight: FontWeight.w700,
                height: 1.50,
              ),
            ),
            GestureDetector(
              onTap: onViewAll,
              child: Row(
                children: [
                  const Text(
                    'View All',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF3164E6),
                      fontSize: 14,
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.w700,
                      height: 1.43,
                    ),
                  ),
                  const SizedBox(width: 2),
                  const Icon(
                    Icons.arrow_forward_ios,
                    color: Color(0xFF3164E6),
                    size: 14,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: workList.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final work = workList[index];
            return WorkItemCard(
              title: work['title'],
              time: work['time'],
              workers: work['workers'],
              status: work['status'],
              statusColor: work['statusColor'],
              statusBg: work['statusBg'],
            );
          },
        ),
      ],
    );
  }
}
