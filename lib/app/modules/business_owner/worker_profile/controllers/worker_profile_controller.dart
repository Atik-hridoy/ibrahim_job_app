import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WorkerProfileController extends GetxController {
  final selectedTab = 0.obs;
  final selectedRating = 0.obs;
  final feedbackController = TextEditingController();
  late Map<String, dynamic> workerData;

  @override
  void onInit() {
    super.onInit();
    workerData = Get.arguments ?? {};
  }

  @override
  void onClose() {
    feedbackController.dispose();
    super.onClose();
  }

  void selectTab(int index) {
    selectedTab.value = index;
  }

  void selectRating(int rating) {
    selectedRating.value = rating;
  }

  void onMessage() {
    Get.snackbar(
      'Message',
      'Opening chat with ${workerData['name']}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void onHireNow() {
    Get.snackbar(
      'Hire Now',
      'Creating job post for ${workerData['name']}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void showRatingDialog() {
    selectedRating.value = 0;
    feedbackController.clear();

    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          width: 382,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              width: 1.7,
              color: Colors.black.withValues(alpha: 0.1),
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0x19000000),
                blurRadius: 6,
                offset: const Offset(0, 4),
                spreadRadius: -4,
              ),
              BoxShadow(
                color: const Color(0x19000000),
                blurRadius: 15,
                offset: const Offset(0, 10),
                spreadRadius: -3,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Close button
              Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: () => Get.back(),
                  child: Opacity(
                    opacity: 0.7,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: const Icon(
                        Icons.close,
                        size: 16,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              // Title and subtitle
              Text(
                'Rate ${workerData['name'] ?? 'Worker'}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF101828),
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'How was your experience working with ${workerData['name'] ?? 'this worker'}?',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF717182),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              // Avatar
              ClipRRect(
                borderRadius: BorderRadius.circular(80),
                child: Image.asset(
                  workerData['avatar'] ?? 'assets/images/avetor_image.png',
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 16),
              // Star rating
              Obx(() => Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      return GestureDetector(
                        onTap: () => selectRating(index + 1),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Icon(
                            index < selectedRating.value
                                ? Icons.star
                                : Icons.star_border,
                            size: 46,
                            color: index < selectedRating.value
                                ? const Color(0xFFFFA500)
                                : const Color(0xFFD1D5DB),
                          ),
                        ),
                      );
                    }),
                  )),
              const SizedBox(height: 24),
              // Feedback text field
              Container(
                height: 110,
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FAFB),
                  border: Border.all(
                    width: 1.24,
                    color: const Color(0xFFE5E7EB),
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: feedbackController,
                  maxLines: 5,
                  decoration: const InputDecoration(
                    hintText: 'Give feedback',
                    hintStyle: TextStyle(
                      color: Color(0x7F111726),
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      letterSpacing: -0.12,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(16),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Action buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          width: 1.7,
                          color: Color(0xFFD0D5DB),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          color: Color(0xFF101828),
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => submitRating(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF155DFC),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Submit Rating',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierColor: Colors.black.withValues(alpha: 0.5),
    );
  }

  void submitRating() {
    if (selectedRating.value == 0) {
      Get.snackbar(
        'Rating Required',
        'Please select a rating',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    Get.back();
    Get.snackbar(
      'Success',
      'Rating submitted successfully',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
