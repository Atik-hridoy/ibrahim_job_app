import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/splash_controller.dart';
import '../widgets/background_circles.dart';
import '../widgets/splash_content.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        clipBehavior: Clip.antiAlias,
        decoration: const BoxDecoration(
          color: Color(0xFF3164E6),
        ),
        child: const Stack(
          children: [
            BackgroundCircles(),
            SplashContent(),
          ],
        ),
      ),
    );
  }
}
