import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/assets.dart';

class UploadCard extends StatelessWidget {
  final IconData? icon;
  final String? iconImagePath;
  final String title;
  final String buttonText;
  final VoidCallback onTap;
  final Rxn<String> fileObservable;
  final bool isOptional;

  const UploadCard({
    super.key,
    this.icon,
    this.iconImagePath,
    required this.title,
    required this.buttonText,
    required this.onTap,
    required this.fileObservable,
    this.isOptional = false,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Color(0xFFF9FAFB),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: fileObservable.value != null
                ? Color(0xFF3164E6)
                : Color(0xFFE5E7EB),
            width: fileObservable.value != null ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            // Icon
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: fileObservable.value != null
                    ? Color(0xFF3164E6).withValues(alpha: 0.1)
                    : Color(0xFFE5E7EB),
                borderRadius: BorderRadius.circular(12),
              ),
              child: fileObservable.value != null
                  ? Icon(
                      Icons.check_circle,
                      color: Color(0xFF3164E6),
                      size: 28,
                    )
                  : iconImagePath != null
                      ? Padding(
                          padding: const EdgeInsets.all(12),
                          child: Image.asset(
                            iconImagePath!,
                            errorBuilder: (context, error, stackTrace) {
                              return Icon(
                                icon ?? Icons.upload_file,
                                color: Color(0xFF697282),
                                size: 28,
                              );
                            },
                          ),
                        )
                      : Icon(
                          icon ?? Icons.upload_file,
                          color: Color(0xFF697282),
                          size: 28,
                        ),
            ),
            const SizedBox(height: 16),
            // Title
            Text(
              fileObservable.value != null ? 'File uploaded' : title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: fileObservable.value != null
                    ? Color(0xFF3164E6)
                    : Color(0xFF697282),
                fontSize: 14,
                fontWeight: fileObservable.value != null
                    ? FontWeight.w600
                    : FontWeight.w400,
              ),
            ),
            if (isOptional && fileObservable.value == null) ...[
              const SizedBox(height: 4),
              Text(
                '(Optional)',
                style: TextStyle(
                  color: Color(0xFF697282),
                  fontSize: 12,
                ),
              ),
            ],
            const SizedBox(height: 16),
            // Button
            GestureDetector(
              onTap: onTap,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Color(0xFFE5E7EB)),
                ),
                child: Text(
                  fileObservable.value != null ? 'Change File' : buttonText,
                  style: TextStyle(
                    color: Color(0xFF354152),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
