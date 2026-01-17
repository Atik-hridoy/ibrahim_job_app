import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';

class ActionButtons extends GetView<HomeController> {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        FloatingActionButton(
          heroTag: 'decrement',
          onPressed: controller.decrement,
          child: const Icon(Icons.remove),
        ),
        const SizedBox(width: 20),
        FloatingActionButton(
          heroTag: 'reset',
          onPressed: controller.reset,
          child: const Icon(Icons.refresh),
        ),
        const SizedBox(width: 20),
        FloatingActionButton(
          heroTag: 'increment',
          onPressed: controller.increment,
          child: const Icon(Icons.add),
        ),
      ],
    );
  }
}
