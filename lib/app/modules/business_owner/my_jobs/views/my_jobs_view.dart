import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/my_jobs_controller.dart';

class MyJobsView extends GetView<MyJobsController> {
  const MyJobsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: SafeArea(
        child: const Center(
          child: Text(
            'My Jobs Screen',
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}
