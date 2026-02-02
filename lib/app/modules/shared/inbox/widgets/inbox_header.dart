import 'package:flutter/material.dart';

class InboxHeader extends StatelessWidget {
  const InboxHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: const Text(
            'Inbox',
            style: TextStyle(
              color: Color(0xFF101727),
              fontSize: 18,
              fontFamily: 'Arial',
              fontWeight: FontWeight.w700,
              height: 1.56,
            ),
          ),
        ),
      ),
    );
  }
}
