import 'package:flutter/material.dart';
import 'notification_icons.dart';

class NotificationCard extends StatelessWidget {
  final String title;
  final String message;
  final String time;
  final Color iconColor;
  final bool isRead;

  const NotificationCard({
    super.key,
    required this.title,
    required this.message,
    required this.time,
    required this.iconColor,
    required this.isRead,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          side: const BorderSide(
            width: 1,
            color: Color(0xFFE5E7EB),
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        shadows: const [
          BoxShadow(
            color: Color(0x19000000),
            blurRadius: 2,
            offset: Offset(0, 1),
            spreadRadius: -1,
          ),
          BoxShadow(
            color: Color(0x19000000),
            blurRadius: 3,
            offset: Offset(0, 1),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: ShapeDecoration(
              color: iconColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(33554400),
              ),
            ),
            child: Center(
              child: _getIcon(),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          color: Color(0xFF101828),
                          fontSize: 16,
                          fontFamily: 'Arial',
                          fontWeight: FontWeight.w700,
                          height: 1.50,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Row(
                      children: [
                        Text(
                          time,
                          style: const TextStyle(
                            color: Color(0xFF858585),
                            fontSize: 10,
                            fontFamily: 'Arial',
                            fontWeight: FontWeight.w400,
                            height: 1.50,
                          ),
                        ),
                        if (!isRead) ...[
                          const SizedBox(width: 8),
                          Container(
                            width: 8,
                            height: 8,
                            decoration: ShapeDecoration(
                              color: const Color(0xFFFB2C36),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(33554400),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: const TextStyle(
                    color: Color(0xFF4A5565),
                    fontSize: 14,
                    fontFamily: 'Arial',
                    fontWeight: FontWeight.w400,
                    height: 1.50,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _getIcon() {
    if (title.contains('Approved')) {
      return CircleCheckIcon(color: const Color(0xFF10B981), size: 24);
    } else if (title.contains('Message')) {
      return MessageCircleIcon(color: const Color(0xFF3164E6), size: 24);
    } else if (title.contains('Payment')) {
      return DollarSignIcon(color: const Color(0xFF10B981), size: 24);
    } else if (title.contains('Reminder')) {
      return ClockIcon(color: const Color(0xFFF59E0B), size: 24);
    } else if (title.contains('Match')) {
      return BriefcaseIcon(color: const Color(0xFF8B5CF6), size: 24);
    }
    return const Icon(Icons.notifications_outlined, color: Color(0xFF3164E6), size: 24);
  }
}
