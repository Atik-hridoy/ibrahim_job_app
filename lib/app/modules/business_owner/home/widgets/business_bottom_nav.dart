import 'package:flutter/material.dart';
import 'custom_nav_icons.dart';

class BusinessBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BusinessBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 81,
      decoration: const ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          side: BorderSide(
            width: 1.24,
            color: Color(0xFFF2F4F6),
          ),
        ),
        shadows: [
          BoxShadow(
            color: Color(0x19000000),
            blurRadius: 6,
            offset: Offset(0, 4),
            spreadRadius: -4,
          ),
          BoxShadow(
            color: Color(0x19000000),
            blurRadius: 15,
            offset: Offset(0, 10),
            spreadRadius: -3,
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(
              iconWidget: (color) => HomeNavIcon(color: color, size: 22),
              label: 'Home',
              index: 0,
            ),
            _buildNavItem(
              iconWidget: (color) => PaymentNavIcon(color: color, size: 22),
              label: 'Payment',
              index: 1,
            ),
            _buildNavItem(
              iconWidget: (color) => InboxNavIcon(color: color, size: 22),
              label: 'Inbox',
              index: 2,
            ),
            _buildNavItem(
              iconWidget: (color) => ProfileNavIcon(color: color, size: 22),
              label: 'Profile',
              index: 3,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required Widget Function(Color) iconWidget,
    required String label,
    required int index,
  }) {
    final isSelected = currentIndex == index;
    final color = isSelected
        ? const Color(0xFF3164E6)
        : const Color(0xFF99A1AE);
    
    return GestureDetector(
      onTap: () => onTap(index),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            iconWidget(color),
            const SizedBox(height: 2),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: color,
                fontSize: 9,
                fontFamily: 'Arial',
                fontWeight: FontWeight.w700,
                height: 1.2,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
