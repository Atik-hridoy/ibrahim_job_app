import 'package:flutter/material.dart';

class PaymentCardItem extends StatelessWidget {
  final String cardType;
  final String lastFourDigits;
  final String expiryDate;
  final bool isDefault;
  final VoidCallback onEdit;

  const PaymentCardItem({
    super.key,
    required this.cardType,
    required this.lastFourDigits,
    required this.expiryDate,
    required this.isDefault,
    required this.onEdit,
  });

  Color get _cardColor {
    if (cardType.toLowerCase() == 'visa') {
      return const Color(0xFF155DFC);
    } else {
      return const Color(0xFF4A5565);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 82,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: isDefault ? const Color(0xFFE5E7EB) : const Color(0xFFF2F4F6),
          width: 1.24,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 2,
            offset: const Offset(0, 1),
            spreadRadius: -1,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: _cardColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.credit_card,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$cardType •••• $lastFourDigits',
                  style: const TextStyle(
                    color: Color(0xFF101727),
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Expires $expiryDate',
                  style: const TextStyle(
                    color: Color(0xFF697282),
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (isDefault)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDCFCE7),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Default',
                    style: TextStyle(
                      color: Color(0xFF008235),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              if (isDefault) const SizedBox(height: 8),
              GestureDetector(
                onTap: onEdit,
                child: Text(
                  'Edit',
                  style: TextStyle(
                    color: isDefault ? const Color(0xFFF44900) : const Color(0xFF3164E6),
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
