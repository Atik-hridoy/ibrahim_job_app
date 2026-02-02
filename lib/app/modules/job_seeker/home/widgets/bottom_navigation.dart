import 'package:flutter/material.dart';

class BottomNavigation extends StatelessWidget {
  final int currentIndex;
  final Function(int)? onTap;
  final VoidCallback? onHomeTap;
  final VoidCallback? onBrowseJobsTap;
  final VoidCallback? onMyJobsTap;
  final VoidCallback? onInboxTap;
  final VoidCallback? onProfileTap;

  const BottomNavigation({
    super.key,
    this.currentIndex = 0,
    this.onTap,
    this.onHomeTap,
    this.onBrowseJobsTap,
    this.onMyJobsTap,
    this.onInboxTap,
    this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildNavItem('Home', Icons.home_rounded, 0, onHomeTap),
          _buildNavItem('Browse Jobs', Icons.search_rounded, 1, onBrowseJobsTap),
          _buildNavItem('My Jobs', Icons.work_history_rounded, 2, onMyJobsTap),
          _buildNavItem('Inbox', Icons.mail_outline_rounded, 3, onInboxTap),
          _buildNavItem('Profile', Icons.account_circle_outlined, 4, onProfileTap),
        ],
      ),
    );
  }

  Widget _buildNavItem(String title, IconData icon, int index, VoidCallback? onTap) {
    final isActive = currentIndex == index;
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive ? const Color(0xFF3164E6) : const Color(0xFF697282),
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isActive ? const Color(0xFF3164E6) : const Color(0xFF697282),
                fontSize: 10,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w500,
                height: 1.33,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
