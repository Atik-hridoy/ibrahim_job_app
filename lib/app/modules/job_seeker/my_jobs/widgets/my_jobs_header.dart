import 'package:flutter/material.dart';

class MyJobsHeader extends StatelessWidget {
  const MyJobsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 26.5),
          child: const Text(
            'My Jobs',
            style: TextStyle(
              color: Color(0xFF101727),
              fontSize: 18,
              fontFamily: 'Arial',
              fontWeight: FontWeight.w700,
              height: 1.50,
            ),
          ),
        ),
      ),
    );
  }
}
