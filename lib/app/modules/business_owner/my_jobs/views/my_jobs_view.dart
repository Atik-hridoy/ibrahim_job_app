import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../controllers/my_jobs_controller.dart';

class MyJobsView extends GetView<MyJobsController> {
  const MyJobsView({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF9FAFB),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, size: 20),
                      onPressed: () => Get.back(),
                      padding: EdgeInsets.zero,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'My Jobs',
                    style: TextStyle(
                      color: Color(0xFF101828),
                      fontSize: 16,
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.w700,
                      height: 1.50,
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Filter Tabs
                    _buildFilterTabs(),
                    const SizedBox(height: 20),

                    // Jobs List
                    Obx(() => Column(
                          children: List.generate(
                            controller.filteredJobs.length,
                            (index) => Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: _buildJobCard(controller.filteredJobs[index]),
                            ),
                          ),
                        )),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterTabs() {
    return Obx(() => Row(
          children: [
            _buildFilterTab('All', 0),
            const SizedBox(width: 12),
            _buildFilterTab('Active', 1),
            const SizedBox(width: 12),
            _buildFilterTab('Completed', 2),
          ],
        ));
  }

  Widget _buildFilterTab(String title, int index) {
    final isSelected = controller.currentFilter.value == index;
    return GestureDetector(
      onTap: () => controller.changeFilter(index),
      child: Container(
        height: 32,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF3164E6) : const Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.white : const Color(0xFF4A5565),
              fontSize: isSelected ? 14 : 12,
              fontFamily: 'Arial',
              fontWeight: FontWeight.w700,
              height: 1.50,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildJobCard(Map<String, dynamic> job) {
    return GestureDetector(
      onTap: () => controller.viewJobDetails(job),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(width: 1, color: const Color(0xFFE5E7EB)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title and Payment Row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Side - Status and Title
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Status Badge
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: job['statusBg'],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: job['statusColor'],
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              job['status'],
                              style: TextStyle(
                                color: job['statusColor'],
                                fontSize: 12,
                                fontFamily: 'Arial',
                                fontWeight: FontWeight.w700,
                                height: 1.50,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Job Title
                      Text(
                        job['title'],
                        style: const TextStyle(
                          color: Color(0xFF101828),
                          fontSize: 18,
                          fontFamily: 'Arial',
                          fontWeight: FontWeight.w700,
                          height: 1.50,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 13),
                // Right Side - Payment
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      job['totalPayment'],
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        color: Color(0xFF3164E6),
                        fontSize: 20,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                        height: 1.40,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Total Payment',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: Color(0xFF4A5565),
                        fontSize: 12,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w400,
                        height: 1.33,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Job Details Row
            Row(
              children: [
                // Date
                Row(
                  children: [
                    const Icon(Icons.calendar_today, size: 16, color: Color(0xFF4A5565)),
                    const SizedBox(width: 8),
                    Text(
                      job['date'],
                      style: const TextStyle(
                        color: Color(0xFF4A5565),
                        fontSize: 14,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w400,
                        height: 1.50,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 48),
                // Time
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 16, color: Color(0xFF4A5565)),
                    const SizedBox(width: 8),
                    Text(
                      job['time'],
                      style: const TextStyle(
                        color: Color(0xFF4A5565),
                        fontSize: 14,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w400,
                        height: 1.50,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Workers and View Details Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Workers
                Row(
                  children: [
                    const Icon(Icons.people_outline, size: 16, color: Color(0xFF4A5565)),
                    const SizedBox(width: 4),
                    Text(
                      job['workers'],
                      style: const TextStyle(
                        color: Color(0xFF4A5565),
                        fontSize: 14,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w400,
                        height: 1.50,
                      ),
                    ),
                  ],
                ),
                // View Details
                Row(
                  children: [
                    const Text(
                      'View Details',
                      style: TextStyle(
                        color: Color(0xFF3164E6),
                        fontSize: 14,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                        height: 1.43,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.arrow_forward, size: 16, color: Color(0xFF3164E6)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
