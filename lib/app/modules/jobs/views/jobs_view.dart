import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/jobs_controller.dart';
import '../widgets/job_list.dart';
import '../widgets/loading_indicator.dart';

class JobsView extends GetView<JobsController> {
  const JobsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jobs'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: controller.refreshJobs,
          ),
        ],
      ),
      body: Obx(
        () => controller.isLoading.value
            ? const LoadingIndicator()
            : JobList(),
      ),
    );
  }
}
