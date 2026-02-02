import 'package:flutter/material.dart';

class ActionButtons extends StatelessWidget {
  final VoidCallback onSendMessage;
  final VoidCallback onCancelJob;

  const ActionButtons({
    super.key,
    required this.onSendMessage,
    required this.onCancelJob,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onSendMessage,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: double.infinity,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(
                width: 1.24,
                color: const Color(0xFF3164E6),
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(
                  Icons.message_outlined,
                  color: Color(0xFF3164E6),
                  size: 20,
                ),
                SizedBox(width: 6),
                Text(
                  'Send Message',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF3164E6),
                    fontSize: 16,
                    fontFamily: 'Arial',
                    fontWeight: FontWeight.w700,
                    height: 1.50,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        InkWell(
          onTap: onCancelJob,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: double.infinity,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(
                width: 1.24,
                color: const Color(0xFFFFC9C9),
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Text(
                'Cancel This Job',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFE7000B),
                  fontSize: 14,
                  fontFamily: 'Arial',
                  fontWeight: FontWeight.w700,
                  height: 1.43,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
