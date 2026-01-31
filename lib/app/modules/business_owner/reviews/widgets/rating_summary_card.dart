import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/reviews_controller.dart';
import 'filter_tabs.dart';

class RatingSummaryCard extends GetView<ReviewsController> {
  const RatingSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left side - Rating number and stars
              Column(
                children: [
                  Obx(() => Text(
                        controller.averageRating.value.toStringAsFixed(1),
                        style: const TextStyle(
                          color: Color(0xFF101727),
                          fontSize: 48,
                          fontWeight: FontWeight.w700,
                          height: 1,
                        ),
                      )),
                  const SizedBox(height: 4),
                  Row(
                    children: List.generate(
                      5,
                      (index) => const Icon(
                        Icons.star,
                        color: Color(0xFFFDC700),
                        size: 16,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Obx(() => Text(
                        '${controller.totalReviews.value} Reviews',
                        style: const TextStyle(
                          color: Color(0xFF697282),
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      )),
                ],
              ),
              const SizedBox(width: 32),
              // Right side - Rating bars
              Expanded(
                child: Column(
                  children: [5, 4, 3, 2, 1].map((rating) {
                    final percentage =
                        controller.ratingDistribution[rating] ?? 0.0;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Text(
                            '$rating',
                            style: const TextStyle(
                              color: Color(0xFF697282),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Stack(
                              children: [
                                Container(
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF3F4F6),
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                ),
                                FractionallySizedBox(
                                  widthFactor: percentage,
                                  child: Container(
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFDC700),
                                      borderRadius: BorderRadius.circular(100),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const FilterTabs(),
        ],
      ),
    );
  }
}
