
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/attendance_controller.dart';

class AttendanceView extends GetView<AttendanceController> {
  const AttendanceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: controller.goBackToActiveTab,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF9FAFB),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        color: Color(0xFF101727),
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Attendance',
                          style: TextStyle(
                            color: Color(0xFF101727),
                            fontSize: 18,
                            fontFamily: 'Arial',
                            fontWeight: FontWeight.w700,
                            height: 1.56,
                          ),
                        ),
                        Text(
                          'Track your work hours',
                          style: TextStyle(
                            color: Color(0xFF697282),
                            fontSize: 12,
                            fontFamily: 'Arial',
                            fontWeight: FontWeight.w400,
                            height: 1.33,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Location Verification Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(21),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: const Color(0xFFF2F4F6),
                          width: 0.91,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x19000000),
                            blurRadius: 2,
                            offset: Offset(0, 1),
                            spreadRadius: -1,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Location Verification',
                            style: TextStyle(
                              color: Color(0xFF101727),
                              fontSize: 14,
                              fontFamily: 'Arial',
                              fontWeight: FontWeight.w700,
                              height: 1.43,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Obx(
                            () => Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 18,
                              ),
                              decoration: BoxDecoration(
                                color: controller.isCheckedIn.value
                                    ? const Color(0xFFF0FDF4)
                                    : const Color(0xFFFEF2F2),
                                border: Border.all(
                                  color: controller.isCheckedIn.value
                                      ? const Color(0xFFBBF7D0)
                                      : const Color(0xFFFFC9C9),
                                  width: 1.82,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: controller.isCheckedIn.value
                                          ? const Color(0xFFDCFCE7)
                                          : const Color(0xFFFFE2E2),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.location_on,
                                      color: controller.isCheckedIn.value
                                          ? const Color(0xFF10B981)
                                          : const Color(0xFFE7000B),
                                      size: 20,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          controller.isCheckedIn.value
                                              ? "You're at the location!"
                                              : 'Getting closer...',
                                          style: TextStyle(
                                            color: controller.isCheckedIn.value
                                                ? const Color(0xFF065F46)
                                                : const Color(0xFF811719),
                                            fontSize: 14,
                                            fontFamily: 'Arial',
                                            fontWeight: FontWeight.w700,
                                            height: 1.43,
                                          ),
                                        ),
                                        Text(
                                          '${controller.locationName.value}, ${controller.distance.value}',
                                          style: const TextStyle(
                                            color: Color(0xFF495565),
                                            fontSize: 12,
                                            fontFamily: 'Arial',
                                            fontWeight: FontWeight.w400,
                                            height: 1.33,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (controller.isCheckedIn.value)
                                    const Icon(
                                      Icons.check_circle,
                                      color: Color(0xFF10B981),
                                      size: 24,
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Map Container
                    Container(
                      width: double.infinity,
                      height: 192,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Stack(
                        children: [
                          // Map gradient background
                          Container(
                            decoration: BoxDecoration(
                              gradient: RadialGradient(
                                center: const Alignment(0.5, 0.5),
                                radius: 0.71,
                                colors: [
                                  const Color(0xFF94A3B8),
                                  Colors.black.withValues(alpha: 0),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          // Location marker
                          Center(
                            child: Opacity(
                              opacity: 0.6,
                              child: Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  color: const Color(0x333164E6),
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Container(
                                    width: 16,
                                    height: 16,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF3164E6),
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 1.82,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // Address card
                          Positioned(
                            left: 16,
                            right: 16,
                            bottom: 16,
                            child: Obx(
                              () => Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.95),
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color(0x19000000),
                                      blurRadius: 6,
                                      offset: Offset(0, 4),
                                      spreadRadius: -4,
                                    ),
                                  ],
                                ),
                                child: Text(
                                  controller.address.value,
                                  style: const TextStyle(
                                    color: Color(0xFF101727),
                                    fontSize: 12,
                                    fontFamily: 'Arial',
                                    fontWeight: FontWeight.w400,
                                    height: 1.33,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Check In Button or Timer + Check Out
                    Obx(
                      () => controller.isCheckedIn.value
                          ? Column(
                              children: [
                                // Work Timer Card
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(21),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFEFF6FF),
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: const Color(0xFFBDDAFF),
                                      width: 1.82,
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      const Text(
                                        'WORK TIMER',
                                        style: TextStyle(
                                          color: Color(0xFF3164E6),
                                          fontSize: 12,
                                          fontFamily: 'Arial',
                                          fontWeight: FontWeight.w700,
                                          height: 1.33,
                                          letterSpacing: 0.5,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        controller.formattedTime,
                                        style: const TextStyle(
                                          color: Color(0xFF101727),
                                          fontSize: 36,
                                          fontFamily: 'Arial',
                                          fontWeight: FontWeight.w700,
                                          height: 1.22,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 16),
                                // Check Out Button
                                InkWell(
                                  onTap: controller.checkOut,
                                  borderRadius: BorderRadius.circular(12),
                                  child: Container(
                                    width: double.infinity,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFE7000B),
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Color(0xFFFFCDD2),
                                          blurRadius: 6,
                                          offset: Offset(0, 4),
                                          spreadRadius: -4,
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: const [
                                        Icon(
                                          Icons.stop,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                        SizedBox(width: 7),
                                        Text(
                                          'Check Out',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: Colors.white,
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
                            )
                          : InkWell(
                              onTap: controller.checkIn,
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                width: double.infinity,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF3164E6),
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color(0xFFBDDAFF),
                                      blurRadius: 6,
                                      offset: Offset(0, 4),
                                      spreadRadius: -4,
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: const [
                                    Icon(
                                      Icons.play_arrow,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                    SizedBox(width: 7),
                                    Text(
                                      'Check In',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white,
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
