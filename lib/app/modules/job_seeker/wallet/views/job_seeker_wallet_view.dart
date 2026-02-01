import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../routes/app_pages.dart';
import '../controllers/job_seeker_wallet_controller.dart';

class JobSeekerWalletView extends GetView<JobSeekerWalletController> {
  const JobSeekerWalletView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        shadowColor: const Color(0x3F000000),
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: InkWell(
            borderRadius: BorderRadius.circular(999),
            onTap: () => Get.back(),
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFFF9FAFB),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_back,
                color: Color(0xFF101727),
              ),
            ),
          ),
        ),
        title: const Text(
          'My Wallet',
          style: TextStyle(
            color: Color(0xFF101727),
            fontSize: 18,
            fontFamily: 'Arial',
            fontWeight: FontWeight.w700,
            height: 1.56,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _WalletBalanceCard(
              onWithdrawTap: () {
                Get.toNamed(Routes.JOB_SEEKER_WITHDRAW);
              },
            ),
            const SizedBox(height: 24),
            const Text(
              'Transaction History',
              style: TextStyle(
                color: Color(0xFF101727),
                fontSize: 16,
                fontFamily: 'Arial',
                fontWeight: FontWeight.w700,
                height: 1.50,
              ),
            ),
            const SizedBox(height: 16),
            _TransactionTile(
              title: 'Event Helper',
              subtitle: 'Today, 2:30 PM',
              amount: '+\$45.00',
              amountColor: const Color(0xFF00A63D),
              iconBg: const Color(0xFFDCFCE7),
              icon: Icons.call_made,
              iconColor: const Color(0xFF00A63D),
            ),
            const SizedBox(height: 12),
            _TransactionTile(
              title: 'Withdrawal',
              subtitle: 'Dec 28, 2025',
              amount: '-\$150.00',
              amountColor: const Color(0xFF101727),
              iconBg: const Color(0xFFFFE2E2),
              icon: Icons.call_made,
              iconColor: const Color(0xFFFB2C36),
            ),
            const SizedBox(height: 12),
            _TransactionTile(
              title: 'Cleaning Service',
              subtitle: 'Dec 27, 2025',
              amount: '+\$80.00',
              amountColor: const Color(0xFF00A63D),
              iconBg: const Color(0xFFDCFCE7),
              icon: Icons.call_made,
              iconColor: const Color(0xFF00A63D),
            ),
            const SizedBox(height: 12),
            _TransactionTile(
              title: 'Bartender',
              subtitle: 'Dec 25, 2025',
              amount: '+\$120.00',
              amountColor: const Color(0xFF00A63D),
              iconBg: const Color(0xFFDCFCE7),
              icon: Icons.call_made,
              iconColor: const Color(0xFF00A63D),
              badgeText: 'Pending',
              badgeBg: const Color(0xFFFEF9C2),
              badgeTextColor: const Color(0xFFA65F00),
            ),
          ],
        ),
      ),
    );
  }
}

class _WalletBalanceCard extends StatelessWidget {
  final VoidCallback? onWithdrawTap;

  const _WalletBalanceCard({this.onWithdrawTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 23, vertical: 36),
      decoration: BoxDecoration(
        color: const Color(0xFF3164E6),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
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
      child: Column(
        children: [
          const Text(
            'Available Balance',
            style: TextStyle(
              color: Color(0xFFDAEAFE),
              fontSize: 14,
              fontFamily: 'Arial',
              fontWeight: FontWeight.w400,
              height: 1.43,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            '\$120.50',
            style: TextStyle(
              color: Colors.white,
              fontSize: 48,
              fontFamily: 'Arial',
              fontWeight: FontWeight.w700,
              height: 1,
              letterSpacing: -1.20,
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton.icon(
              onPressed: onWithdrawTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF3164E6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 0,
              ),
              icon: const Icon(Icons.call_made, size: 18),
              label: const Text(
                'Withdraw',
                style: TextStyle(
                  color: Color(0xFF3164E6),
                  fontSize: 14,
                  fontFamily: 'Arial',
                  fontWeight: FontWeight.w700,
                  height: 1.43,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TransactionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String amount;
  final Color amountColor;
  final Color iconBg;
  final IconData icon;
  final Color iconColor;
  final String? badgeText;
  final Color? badgeBg;
  final Color? badgeTextColor;

  const _TransactionTile({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.amountColor,
    required this.iconBg,
    required this.icon,
    required this.iconColor,
    this.badgeText,
    this.badgeBg,
    this.badgeTextColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF2F4F6), width: 1.24),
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconBg,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Color(0xFF101727),
                      fontSize: 14,
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.w700,
                      height: 1.43,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Color(0xFF99A1AE),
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
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: amountColor,
                  fontSize: 16,
                  fontFamily: 'Arial',
                  fontWeight: FontWeight.w700,
                  height: 1.50,
                ),
              ),
              if (badgeText != null) ...[
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    color: badgeBg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    badgeText!,
                    style: TextStyle(
                      color: badgeTextColor,
                      fontSize: 10,
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.w700,
                      height: 1.50,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
