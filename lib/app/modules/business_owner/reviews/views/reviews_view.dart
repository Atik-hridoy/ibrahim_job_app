import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/reviews_controller.dart';
import '../widgets/reviews_header.dart';
import '../widgets/rating_summary_card.dart';
import '../widgets/review_item.dart';

class ReviewsView extends GetView<ReviewsController> {
  const ReviewsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: Column(
          children: [
            const ReviewsHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(21),
                child: Column(
                  children: [
                    const RatingSummaryCard(),
                    const SizedBox(height: 16),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.reviews.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        final review = controller.reviews[index];
                        return ReviewItem(
                          name: review['name'] as String,
                          date: review['date'] as String,
                          category: review['category'] as String,
                          rating: review['rating'] as double,
                          comment: review['comment'] as String,
                          avatar: review['avatar'] as String,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
