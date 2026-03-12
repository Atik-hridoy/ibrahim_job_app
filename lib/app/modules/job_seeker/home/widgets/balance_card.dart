import 'package:flutter/material.dart';

class BalanceCard extends StatelessWidget {
  final VoidCallback? onBalanceTap;
  final String balance;

  const BalanceCard({
    super.key,
    this.onBalanceTap,
    this.balance = '0.00',
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onBalanceTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.1),
          border: Border.all(
            color: const Color(0x33FFFEFE),
            width: 1.22,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Available Balance',
                  style: TextStyle(
                    color: Color(0xFFDAEAFE),
                    fontSize: 12,
                    fontFamily: 'Arial',
                    fontWeight: FontWeight.w400,
                    height: 1.33,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '\$$balance',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontFamily: 'Arial',
                    fontWeight: FontWeight.w700,
                    height: 1.20,
                    letterSpacing: -0.75,
                  ),
                ),
              ],
            ),
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.16),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Icon(
                  Icons.attach_money,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
