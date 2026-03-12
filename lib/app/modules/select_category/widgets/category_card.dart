import 'package:flutter/material.dart';
import 'package:job_app_by_ibrahim/app/config/api/api_enpoint.dart';

class CategoryCard extends StatelessWidget {
  final String? imageUrl;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    this.imageUrl,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE8EEFF) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFF4267F5) : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            imageUrl != null && imageUrl!.isNotEmpty
                ? Image.network(
              "${ApiEndPoint.appImagUrl}$imageUrl",
              height: 50,
              width: 50,
              fit: BoxFit.cover,
            )
                : const Icon(Icons.work_outline, size: 40),
            const SizedBox(height: 12),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: isSelected ? const Color(0xFF4267F5) : Colors.black87,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
