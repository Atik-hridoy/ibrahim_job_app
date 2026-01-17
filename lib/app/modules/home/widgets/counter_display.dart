import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';

class CounterDisplay extends GetView<HomeController> {
  const CounterDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Text(
        '${controller.counter.value}',
        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
            ),
      ),
    );
  }
}
