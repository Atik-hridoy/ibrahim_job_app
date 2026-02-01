import 'package:flutter/material.dart';

class CategoryGrid extends StatelessWidget {
  final Function(String)? onCategoryTap;

  const CategoryGrid({
    super.key,
    this.onCategoryTap,
  });

  @override
  Widget build(BuildContext context) {
    const categories = [
      'Waiter',
      'Nurse',
      'Security Guard',
      'Cook',
      'Cleaner',
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: categories
          .map(
            (category) => _CategoryItem(
              title: category,
              icon: _iconFor(category),
              color: _colorFor(category),
              onTap: () => onCategoryTap?.call(category),
            ),
          )
          .toList(),
    );
  }

  IconData _iconFor(String title) {
    switch (title) {
      case 'Waiter':
        return Icons.restaurant;
      case 'Nurse':
        return Icons.health_and_safety;
      case 'Security Guard':
        return Icons.shield;
      case 'Cook':
        return Icons.ramen_dining;
      case 'Cleaner':
        return Icons.cleaning_services;
      default:
        return Icons.work;
    }
  }

  Color _colorFor(String title) {
    switch (title) {
      case 'Waiter':
        return const Color(0xFFFF8A00);
      case 'Nurse':
        return const Color(0xFFFF4DA8);
      case 'Security Guard':
        return const Color(0xFF7C3AED);
      case 'Cook':
        return const Color(0xFFFFB020);
      case 'Cleaner':
        return const Color(0xFF3164E6);
      default:
        return const Color(0xFF3164E6);
    }
  }
}

class _CategoryItem extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  const _CategoryItem({
    required this.title,
    required this.icon,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 64,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Icon(
                  icon,
                  color: color,
                  size: 22,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFF4A5565),
                fontSize: 10,
                fontFamily: 'Arial',
                fontWeight: FontWeight.w400,
                height: 1.50,
                letterSpacing: -0.10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
