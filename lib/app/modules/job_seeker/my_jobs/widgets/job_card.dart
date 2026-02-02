import 'package:flutter/material.dart';

class JobCard extends StatelessWidget {
  final String title;
  final String price;
  final String date;
  final String time;
  final String distance;
  final String status;
  final Color statusColor;
  final Color statusBg;
  final bool isHighlighted;
  final VoidCallback? onTap;

  const JobCard({
    super.key,
    required this.title,
    required this.price,
    required this.date,
    required this.time,
    required this.distance,
    required this.status,
    required this.statusColor,
    required this.statusBg,
    this.isHighlighted = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: isHighlighted
            ? Border.all(
                color: const Color(0xFF3164E6),
                width: 4,
              )
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: status == 'Ready to Start' ? 8 : 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: statusBg,
                        borderRadius: BorderRadius.circular(
                          status == 'Ready to Start' ? 11111 : 16,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (status == 'Ready to Start') ...[
                            const Icon(
                              Icons.access_time,
                              size: 12,
                              color: Color(0xFFCA3500),
                            ),
                            const SizedBox(width: 4),
                          ],
                          Text(
                            status,
                            style: TextStyle(
                              color: statusColor,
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
                    const SizedBox(height: 8),
                    Text(
                      title,
                      style: const TextStyle(
                        color: Color(0xFF101828),
                        fontSize: 18,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                        height: 1.50,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 13),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    price,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      color: Color(0xFF3164E6),
                      fontSize: 20,
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.w700,
                      height: 1.40,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Total Payment',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      color: Color(0xFF4A5565),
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
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(
                Icons.calendar_today_outlined,
                size: 16,
                color: Color(0xFF4A5565),
              ),
              const SizedBox(width: 8),
              Text(
                date,
                style: const TextStyle(
                  color: Color(0xFF4A5565),
                  fontSize: 14,
                  fontFamily: 'Arial',
                  fontWeight: FontWeight.w400,
                  height: 1.50,
                ),
              ),
              const Spacer(),
              const Icon(
                Icons.access_time_outlined,
                size: 16,
                color: Color(0xFF4A5565),
              ),
              const SizedBox(width: 8),
              Text(
                time,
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
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    size: 16,
                    color: Color(0xFF4A5565),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    distance,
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
              GestureDetector(
                onTap: onTap,
                child: Row(
                  children: [
                    const Text(
                      'View Details',
                      style: TextStyle(
                        color: Color(0xFF3164E6),
                        fontSize: 14,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                        height: 1.43,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.chevron_right,
                      size: 16,
                      color: Color(0xFF3164E6),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
