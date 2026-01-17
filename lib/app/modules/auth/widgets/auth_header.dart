import 'package:flutter/material.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: Text(
            'Welcome Back',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF3164E6),
              fontSize: 30,
              fontFamily: 'Arial',
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: 339,
          child: Text(
            'Find and book services easily',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF4A5565),
              fontSize: 16,
              fontFamily: 'Arial',
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}
