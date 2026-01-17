import 'package:flutter/material.dart';

class PageIndicator extends StatelessWidget {
  final int currentIndex;
  final int totalPages;

  const PageIndicator({
    super.key,
    required this.currentIndex,
    required this.totalPages,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(totalPages, (index) {
        final isActive = index == currentIndex;
        return Container(
          margin: const EdgeInsets.only(right: 8),
          width: isActive ? 32 : 8,
          height: 6,
          decoration: ShapeDecoration(
            color: Colors.white.withValues(alpha: isActive ? 1.0 : 0.4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(33554400),
            ),
          ),
        );
      }),
    );
  }
}
