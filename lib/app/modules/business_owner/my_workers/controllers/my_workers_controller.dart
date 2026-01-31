import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../routes/app_pages.dart';
import '../../worker_profile/controllers/worker_profile_controller.dart';

class MyWorkersController extends GetxController {
  final showFavoritesOnly = false.obs;
  final isSelectionMode = false.obs;
  final selectedWorkers = <String>[].obs;

  final workers = <Map<String, dynamic>>[
    {
      'id': '1',
      'name': 'Sarah Johnson',
      'avatar': 'assets/images/avetor_image.png',
      'rating': 4.8,
      'jobsTogether': 8,
      'isFavorite': true,
    },
    {
      'id': '2',
      'name': 'Michael Chen',
      'avatar': 'assets/images/avetor_image.png',
      'rating': 4.9,
      'jobsTogether': 12,
      'isFavorite': true,
    },
    {
      'id': '3',
      'name': 'Emma Rodriguez',
      'avatar': 'assets/images/avetor_image.png',
      'rating': 4.7,
      'jobsTogether': 5,
      'isFavorite': false,
    },
    {
      'id': '4',
      'name': 'David Kim',
      'avatar': 'assets/images/avetor_image.png',
      'rating': 4.6,
      'jobsTogether': 7,
      'isFavorite': false,
    },
    {
      'id': '5',
      'name': 'Jennifer Lee',
      'avatar': 'assets/images/avetor_image.png',
      'rating': 4.9,
      'jobsTogether': 15,
      'isFavorite': false,
    },
  ].obs;

  List<Map<String, dynamic>> get filteredWorkers {
    if (showFavoritesOnly.value) {
      return workers.where((worker) => worker['isFavorite'] == true).toList();
    }
    return workers;
  }

  int get favoritesCount {
    return workers.where((worker) => worker['isFavorite'] == true).length;
  }

  void toggleFavorite(String workerId) {
    final index = workers.indexWhere((w) => w['id'] == workerId);
    if (index != -1) {
      workers[index]['isFavorite'] = !workers[index]['isFavorite'];
      workers.refresh();
    }
  }

  void toggleFavoritesFilter() {
    showFavoritesOnly.value = !showFavoritesOnly.value;
  }

  void toggleWorkerSelection(String workerId) {
    if (selectedWorkers.contains(workerId)) {
      selectedWorkers.remove(workerId);
      if (selectedWorkers.isEmpty) {
        isSelectionMode.value = false;
      }
    } else {
      selectedWorkers.add(workerId);
      isSelectionMode.value = true;
    }
  }

  void clearSelection() {
    selectedWorkers.clear();
    isSelectionMode.value = false;
  }

  void deleteSelectedWorkers() {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          width: 382,
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: const Color(0xFFFEE2E2),
                  borderRadius: BorderRadius.circular(32),
                ),
                child: const Icon(
                  Icons.delete_outline,
                  size: 32,
                  color: Color(0xFFDC2626),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Delete Selected Workers?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF101828),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Are you sure you want to remove ${selectedWorkers.length} worker${selectedWorkers.length > 1 ? 's' : ''} from your favourites? This action cannot be undone.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          width: 1.5,
                          color: Color(0xFFD1D5DB),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          color: Color(0xFF101828),
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        workers.removeWhere(
                            (w) => selectedWorkers.contains(w['id']));
                        Get.back();
                        clearSelection();
                        Get.snackbar(
                          'Success',
                          '${selectedWorkers.length} worker${selectedWorkers.length > 1 ? 's' : ''} removed',
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: const Color(0xFF10B981),
                          colorText: Colors.white,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFDC2626),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Delete',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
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

  void hireSelectedWorkers() {
    clearSelection();
    Get.toNamed(Routes.BUSINESS_OWNER_POST_JOB);
  }

  void onHireAgain(String workerId) {
    final worker = workers.firstWhere((w) => w['id'] == workerId);
    Get.snackbar(
      'Hire Again',
      'Creating job post for ${worker['name']}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void onMessage(String workerId) {
    final worker = workers.firstWhere((w) => w['id'] == workerId);
    Get.snackbar(
      'Message',
      'Opening chat with ${worker['name']}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void onViewProfile(String workerId) {
    final worker = workers.firstWhere((w) => w['id'] == workerId);
    Get.toNamed(
      Routes.BUSINESS_OWNER_WORKER_PROFILE,
      arguments: worker,
    );
  }

  void onRateWorker(String workerId) {
    final worker = workers.firstWhere((w) => w['id'] == workerId);
    // Create a temporary controller to show the rating dialog
    final tempController = WorkerProfileController();
    tempController.workerData = worker;
    tempController.showRatingDialog();
  }

  void onRemoveWorker(String workerId) {
    final worker = workers.firstWhere((w) => w['id'] == workerId);
    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          width: 382,
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Delete icon
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: const Color(0xFFFEE2E2),
                  borderRadius: BorderRadius.circular(32),
                ),
                child: const Icon(
                  Icons.delete_outline,
                  size: 32,
                  color: Color(0xFFDC2626),
                ),
              ),
              const SizedBox(height: 24),
              // Title
              const Text(
                'Delete Selected Workers?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF101828),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 12),
              // Description
              Text(
                'Are you sure you want to remove 1 worker from your favourites? This action cannot be undone.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 32),
              // Action buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          width: 1.5,
                          color: Color(0xFFD1D5DB),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          color: Color(0xFF101828),
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        workers.removeWhere((w) => w['id'] == workerId);
                        Get.back();
                        Get.snackbar(
                          'Success',
                          '${worker['name']} has been removed',
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: const Color(0xFF10B981),
                          colorText: Colors.white,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFDC2626),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Delete',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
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
}
