import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/faq_controller.dart';
import '../widgets/faq_header.dart';
import '../widgets/help_banner.dart';
import '../widgets/faq_category.dart';

class FaqView extends GetView<FaqController> {
  const FaqView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const FaqHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(21.5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HelpBanner(),
                    const SizedBox(height: 16),
                    ...controller.faqCategories.map((category) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: FaqCategory(
                          title: category['title'] as String,
                          items: category['items'] as List<Map<String, String>>,
                        ),
                      );
                    }).toList(),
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
