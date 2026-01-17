import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/jobs_controller.dart';

class JobCard extends GetView<JobsController> {
  final Map<String, String> job;
  final int index;

  const JobCard({
    super.key,
    required this.job,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      elevation: 2,
      child: ListTile(
        contentPadding: const EdgeInsets.all(16.0),
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          child: const Icon(Icons.work, color: Colors.white),
        ),
        title: Text(
          job['title'] ?? '',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text(job['company'] ?? ''),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.location_on, size: 16),
                const SizedBox(width: 4),
                Text(job['location'] ?? ''),
              ],
            ),
          ],
        ),
        trailing: ElevatedButton(
          onPressed: () => controller.applyForJob(index),
          child: const Text('Apply'),
        ),
      ),
    );
  }
}
