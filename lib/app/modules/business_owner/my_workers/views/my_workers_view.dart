import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/my_workers_controller.dart';

class MyWorkersView extends GetView<MyWorkersController> {
  const MyWorkersView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'My Workers',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Obx(() => Padding(
                padding: const EdgeInsets.only(right: 16),
                child: InkWell(
                  onTap: controller.toggleFavoritesFilter,
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: controller.showFavoritesOnly.value
                          ? const Color(0xFF6C5CE7)
                          : Colors.grey[200],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.favorite,
                          size: 16,
                          color: controller.showFavoritesOnly.value
                              ? Colors.white
                              : Colors.grey[600],
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Favourites',
                          style: TextStyle(
                            color: controller.showFavoritesOnly.value
                                ? Colors.white
                                : Colors.grey[600],
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: controller.showFavoritesOnly.value
                                ? Colors.white.withValues(alpha: 0.3)
                                : Colors.grey[400],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '${controller.favoritesCount}',
                            style: TextStyle(
                              color: controller.showFavoritesOnly.value
                                  ? Colors.white
                                  : Colors.grey[800],
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )),
        ],
      ),
      body: Stack(
        children: [
          Obx(() {
            final workers = controller.filteredWorkers;

            if (workers.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.people_outline,
                      size: 64,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No workers found',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              );
            }

            return ListView.separated(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: controller.isSelectionMode.value ? 100 : 16,
              ),
              itemCount: workers.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final worker = workers[index];
                return _buildWorkerCard(worker);
              },
            );
          }),
          Obx(() => controller.isSelectionMode.value
              ? _buildBottomActionBar()
              : const SizedBox.shrink()),
        ],
      ),
    );
  }

  Widget _buildWorkerCard(Map<String, dynamic> worker) {
    return Obx(() {
      final isSelected = controller.selectedWorkers.contains(worker['id']);
      final isSelectionMode = controller.isSelectionMode.value;

      return GestureDetector(
        onTap: isSelectionMode
            ? () => controller.toggleWorkerSelection(worker['id'])
            : null,
        onLongPress: !isSelectionMode
            ? () => controller.toggleWorkerSelection(worker['id'])
            : null,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected
                  ? const Color(0xFF6C5CE7)
                  : Colors.grey[300]!,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  // Checkbox (only visible in selection mode)
                  if (isSelectionMode) ...[
                    Checkbox(
                      value: isSelected,
                      onChanged: (_) =>
                          controller.toggleWorkerSelection(worker['id']),
                      activeColor: const Color(0xFF6C5CE7),
                    ),
                    const SizedBox(width: 8),
                  ],
                  // Avatar
                  CircleAvatar(
                    radius: 28,
                    backgroundImage: AssetImage(worker['avatar']),
                  ),
                  const SizedBox(width: 12),
                  // Name and rating
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          worker['name'],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              size: 16,
                              color: Color(0xFFFFA500),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${worker['rating']}',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                '${worker['jobsTogether']} Jobs together',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Favorite icon and menu (hidden in selection mode)
                  if (!isSelectionMode) ...[
                    IconButton(
                      icon: Icon(
                        worker['isFavorite']
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: worker['isFavorite']
                            ? const Color(0xFFFF4757)
                            : Colors.grey[400],
                      ),
                      onPressed: () => controller.toggleFavorite(worker['id']),
                    ),
                    PopupMenuButton<String>(
                      icon: Icon(Icons.more_vert, color: Colors.grey[600]),
                      onSelected: (value) {
                        switch (value) {
                          case 'view_profile':
                            controller.onViewProfile(worker['id']);
                            break;
                          case 'rate_worker':
                            controller.onRateWorker(worker['id']);
                            break;
                          case 'remove_worker':
                            controller.onRemoveWorker(worker['id']);
                            break;
                        }
                      },
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: 'view_profile',
                          child: Row(
                            children: [
                              Icon(Icons.person_outline, size: 20),
                              SizedBox(width: 12),
                              Text('View Profile'),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'rate_worker',
                          child: Row(
                            children: [
                              Icon(Icons.star_outline, size: 20),
                              SizedBox(width: 12),
                              Text('Rate Worker'),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'remove_worker',
                          child: Row(
                            children: [
                              Icon(Icons.delete_outline,
                                  size: 20, color: Colors.red),
                              SizedBox(width: 12),
                              Text('Remove Worker',
                                  style: TextStyle(color: Colors.red)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
              // Action buttons (hidden in selection mode)
              if (!isSelectionMode) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => controller.onHireAgain(worker['id']),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFF6C5CE7)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text(
                          'Hire Again',
                          style: TextStyle(
                            color: Color(0xFF6C5CE7),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => controller.onMessage(worker['id']),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6C5CE7),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Message',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      );
    });
  }

  Widget _buildBottomActionBar() {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(Icons.people, size: 20, color: Colors.grey[600]),
            const SizedBox(width: 8),
            Obx(() => Text(
                  '${controller.selectedWorkers.length} workers selected',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                )),
            const Spacer(),
            OutlinedButton.icon(
              onPressed: controller.deleteSelectedWorkers,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFFDC2626)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              icon: const Icon(
                Icons.delete_outline,
                size: 18,
                color: Color(0xFFDC2626),
              ),
              label: const Text(
                'Delete',
                style: TextStyle(
                  color: Color(0xFFDC2626),
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: controller.hireSelectedWorkers,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6C5CE7),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                elevation: 0,
              ),
              child: const Text(
                'Hire Again',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
