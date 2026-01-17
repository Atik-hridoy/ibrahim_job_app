import 'package:flutter/material.dart';
import '../../../core/utils/assets.dart';

class SplashContent extends StatelessWidget {
  const SplashContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            Assets.splash,
            width: 300,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
