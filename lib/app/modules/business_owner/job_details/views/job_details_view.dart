import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../controllers/job_details_controller.dart';

class JobDetailsView extends GetView<JobDetailsController> {
  const JobDetailsView({super.key});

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
                    'Job Details',
                    style: TextStyle(
                      color: Color(0xFF101828),
                      fontSize: 18,
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.w700,
                      height: 1.50,
                    ),
                  ),
                  const Spacer(),
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.more_vert, size: 24),
                    offset: const Offset(0, 40),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    onSelected: (value) {
                      if (value == 'edit') {
                        controller.editJob();
                      } else if (value == 'delete') {
                        controller.deleteJob();
                      }
                    },
                    itemBuilder: (BuildContext context) => [
                      const PopupMenuItem<String>(
                        value: 'edit',
                        child: Row(
                          children: [
                            Icon(Icons.edit_outlined,
                                size: 20, color: Color(0xFF4A5565)),
                            SizedBox(width: 12),
                            Text(
                              'Edit',
                              style: TextStyle(
                                color: Color(0xFF4A5565),
                                fontSize: 14,
                                fontFamily: 'Arial',
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const PopupMenuItem<String>(
                        value: 'delete',
                        child: Row(
                          children: [
                            Icon(Icons.delete_outline,
                                size: 20, color: Color(0xFFDC2626)),
                            SizedBox(width: 12),
                            Text(
                              'Delete',
                              style: TextStyle(
                                color: Color(0xFFDC2626),
                                fontSize: 14,
                                fontFamily: 'Arial',
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Success Banner
                    Obx(() => controller.showUpdateBanner.value
                        ? Container(
                            margin: const EdgeInsets.only(bottom: 20),
                            padding: const EdgeInsets.all(17),
                            decoration: BoxDecoration(
                              color: const Color(0xFFECFDF3),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                  width: 1.22, color: const Color(0xFFBFFCD9)),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x19000000),
                                  blurRadius: 12,
                                  offset: Offset(0, 4),
                                  spreadRadius: 0,
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.check_circle,
                                    size: 20, color: Color(0xFF008A2E)),
                                const SizedBox(width: 12),
                                const Text(
                                  'Job post has been update',
                                  style: TextStyle(
                                    color: Color(0xFF008A2E),
                                    fontSize: 14,
                                    fontFamily: 'Arial',
                                    fontWeight: FontWeight.w400,
                                    height: 1.50,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : const SizedBox.shrink()),

                    // Main Info Card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            width: 1.24, color: const Color(0xFFE5E7EB)),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x19000000),
                            blurRadius: 2,
                            offset: Offset(0, 1),
                            spreadRadius: -1,
                          ),
                          BoxShadow(
                            color: Color(0x19000000),
                            blurRadius: 3,
                            offset: Offset(0, 1),
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            controller.jobData['title'],
                            style: const TextStyle(
                              color: Color(0xFF101727),
                              fontSize: 16,
                              fontFamily: 'Arial',
                              fontWeight: FontWeight.w700,
                              height: 1.50,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 3),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFDBEAFE),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  controller.jobData['category'],
                                  style: const TextStyle(
                                    color: Color(0xFF1447E6),
                                    fontSize: 12,
                                    fontFamily: 'Arial',
                                    fontWeight: FontWeight.w700,
                                    height: 1.50,
                                  ),
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.access_time,
                                      size: 16, color: Color(0xFF4A5565)),
                                  const SizedBox(width: 4),
                                  Text(
                                    controller.jobData['postedTime'],
                                    style: const TextStyle(
                                      color: Color(0xFF4A5565),
                                      fontSize: 12,
                                      fontFamily: 'Arial',
                                      fontWeight: FontWeight.w400,
                                      height: 1.50,
                                      letterSpacing: -0.12,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.people_outline,
                                      size: 16, color: Color(0xFF4A5565)),
                                  const SizedBox(width: 4),
                                  Text(
                                    controller.jobData['workersNeeded'],
                                    style: const TextStyle(
                                      color: Color(0xFF4A5565),
                                      fontSize: 12,
                                      fontFamily: 'Arial',
                                      fontWeight: FontWeight.w400,
                                      height: 1.50,
                                      letterSpacing: -0.12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // Date & Budget Row
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFEFF6FF),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(Icons.calendar_today,
                                              size: 16,
                                              color: Color(0xFF101828)),
                                          const SizedBox(width: 8),
                                          const Text(
                                            'Date & Time',
                                            style: TextStyle(
                                              color: Color(0xFF101828),
                                              fontSize: 12,
                                              fontFamily: 'Arial',
                                              fontWeight: FontWeight.w700,
                                              height: 1.50,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        controller.jobData['date'],
                                        style: const TextStyle(
                                          color: Color(0xFF4A5565),
                                          fontSize: 14,
                                          fontFamily: 'Arial',
                                          fontWeight: FontWeight.w700,
                                          height: 1.50,
                                        ),
                                      ),
                                      Text(
                                        controller.jobData['time'],
                                        style: const TextStyle(
                                          color: Color(0xFF4A5565),
                                          fontSize: 12,
                                          fontFamily: 'Arial',
                                          fontWeight: FontWeight.w400,
                                          height: 1.50,
                                          letterSpacing: -0.12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFEFF6FF),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(Icons.attach_money,
                                              size: 16,
                                              color: Color(0xFF101828)),
                                          const SizedBox(width: 8),
                                          const Text(
                                            'Budget',
                                            style: TextStyle(
                                              color: Color(0xFF101828),
                                              fontSize: 12,
                                              fontFamily: 'Arial',
                                              fontWeight: FontWeight.w700,
                                              height: 1.50,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        controller.jobData['budget'],
                                        style: const TextStyle(
                                          color: Color(0xFF4A5565),
                                          fontSize: 14,
                                          fontFamily: 'Arial',
                                          fontWeight: FontWeight.w700,
                                          height: 1.50,
                                        ),
                                      ),
                                      Text(
                                        controller.jobData['budgetNote'],
                                        style: const TextStyle(
                                          color: Color(0xFF4A5565),
                                          fontSize: 12,
                                          fontFamily: 'Arial',
                                          fontWeight: FontWeight.w400,
                                          height: 1.50,
                                          letterSpacing: -0.12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // Location
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.location_on_outlined,
                                      size: 16, color: Color(0xFF101828)),
                                  const SizedBox(width: 8),
                                  const Text(
                                    'Location',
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
                              const SizedBox(height: 8),
                              Text(
                                controller.jobData['location'],
                                style: const TextStyle(
                                  color: Color(0xFF101828),
                                  fontSize: 14,
                                  fontFamily: 'Arial',
                                  fontWeight: FontWeight.w400,
                                  height: 1.50,
                                ),
                              ),
                              Text(
                                controller.jobData['address'],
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
                          const SizedBox(height: 16),

                          // Budget Breakdown
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                      Icons.account_balance_wallet_outlined,
                                      size: 16,
                                      color: Color(0xFF101828)),
                                  const SizedBox(width: 8),
                                  const Text(
                                    'Budget Breakdown',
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
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEFF6FF),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text(
                                          'Total Budget:',
                                          style: TextStyle(
                                            color: Color(0xFF495565),
                                            fontSize: 14,
                                            fontFamily: 'Arial',
                                            fontWeight: FontWeight.w400,
                                            height: 1.50,
                                          ),
                                        ),
                                        Text(
                                          controller.jobData['totalBudget'],
                                          style: const TextStyle(
                                            color: Color(0xFF101828),
                                            fontSize: 14,
                                            fontFamily: 'Arial',
                                            fontWeight: FontWeight.w700,
                                            height: 1.50,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text(
                                          'Workers Needed:',
                                          style: TextStyle(
                                            color: Color(0xFF495565),
                                            fontSize: 14,
                                            fontFamily: 'Arial',
                                            fontWeight: FontWeight.w400,
                                            height: 1.50,
                                          ),
                                        ),
                                        Text(
                                          controller.jobData['workersCount'],
                                          textAlign: TextAlign.right,
                                          style: const TextStyle(
                                            color: Color(0xFF101828),
                                            fontSize: 14,
                                            fontFamily: 'Arial',
                                            fontWeight: FontWeight.w700,
                                            height: 1.50,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 8),
                                      decoration: const BoxDecoration(
                                        border: Border(
                                          top: BorderSide(
                                              width: 1.24,
                                              color: Color(0x353164E6)),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text(
                                            'Rate per worker:',
                                            style: TextStyle(
                                              color: Color(0xFF101828),
                                              fontSize: 14,
                                              fontFamily: 'Arial',
                                              fontWeight: FontWeight.w700,
                                              height: 1.50,
                                            ),
                                          ),
                                          Text(
                                            controller.jobData['ratePerWorker'],
                                            style: const TextStyle(
                                              color: Color(0xFF3164E6),
                                              fontSize: 18,
                                              fontFamily: 'Arial',
                                              fontWeight: FontWeight.w700,
                                              height: 1.50,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Job Description
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            width: 1.24, color: const Color(0xFFE5E7EB)),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x19000000),
                            blurRadius: 2,
                            offset: Offset(0, 1),
                            spreadRadius: -1,
                          ),
                          BoxShadow(
                            color: Color(0x19000000),
                            blurRadius: 3,
                            offset: Offset(0, 1),
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 6,
                                height: 20,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF3164E6),
                                  borderRadius: BorderRadius.circular(100),
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'Job Description',
                                style: TextStyle(
                                  color: Color(0xFF101727),
                                  fontSize: 16,
                                  fontFamily: 'Arial',
                                  fontWeight: FontWeight.w700,
                                  height: 1.50,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            controller.jobData['description'],
                            style: const TextStyle(
                              color: Color(0xFF495565),
                              fontSize: 14,
                              fontFamily: 'Arial',
                              fontWeight: FontWeight.w400,
                              height: 1.63,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Requirements
                    Container(
                      padding: const EdgeInsets.all(21),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            width: 1.24, color: const Color(0xFFE5E7EB)),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x19000000),
                            blurRadius: 2,
                            offset: Offset(0, 1),
                            spreadRadius: -1,
                          ),
                          BoxShadow(
                            color: Color(0x19000000),
                            blurRadius: 3,
                            offset: Offset(0, 1),
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 6,
                                height: 20,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF3164E6),
                                  borderRadius: BorderRadius.circular(100),
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'Requirements',
                                style: TextStyle(
                                  color: Color(0xFF101727),
                                  fontSize: 16,
                                  fontFamily: 'Arial',
                                  fontWeight: FontWeight.w700,
                                  height: 1.50,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          ...List.generate(
                            controller.jobData['requirements'].length,
                            (index) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                children: [
                                  Container(
                                    width: 20,
                                    height: 20,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFF0FDF4),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.check,
                                      size: 12,
                                      color: Color(0xFF22C55E),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      controller.jobData['requirements'][index],
                                      style: const TextStyle(
                                        color: Color(0xFF495565),
                                        fontSize: 14,
                                        fontFamily: 'Arial',
                                        fontWeight: FontWeight.w400,
                                        height: 1.43,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Assigned Workers Button
                    GestureDetector(
                      onTap: controller.viewAssignedWorkers,
                      child: Container(
                        height: 49,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEFF6FF),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.people,
                                size: 24, color: Color(0xFF3164E6)),
                            const SizedBox(width: 10),
                            Text(
                              'Assigned Workers (${controller.jobData['assignedWorkers']})',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Color(0xFF3164E6),
                                fontSize: 16,
                                fontFamily: 'Arial',
                                fontWeight: FontWeight.w700,
                                height: 1.50,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
