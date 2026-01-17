import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/jobs_controller.dart';
import 'job_card.dart';

class JobList extends GetView<JobsController> {
  const JobList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.jobs.isEmpty
          ? const Center(
              child: Text('No jobs available'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: controller.jobs.length,
              itemBuilder: (context, index) {
                return JobCard(
                  job: controller.jobs[index],
                  index: index,
                );
              },
            ),
    );
  }
}
