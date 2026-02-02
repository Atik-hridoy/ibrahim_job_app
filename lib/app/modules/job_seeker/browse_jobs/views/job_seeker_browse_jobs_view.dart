import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../routes/app_pages.dart';
import '../../home/widgets/bottom_navigation.dart';
import '../controllers/job_seeker_browse_jobs_controller.dart';

class JobSeekerBrowseJobsView extends GetView<JobSeekerBrowseJobsController> {
  const JobSeekerBrowseJobsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Stack(
        children: [
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 104),
              child: Column(
                children: [
                  _HeaderSection(
                    onBack: () => Get.back(),
                    onFilter: () => Get.toNamed(Routes.JOB_SEEKER_FILTER),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: const [
                        _JobCard(),
                        SizedBox(height: 12),
                        _JobCard(),
                        SizedBox(height: 12),
                        _JobCard(),
                        SizedBox(height: 12),
                        _JobCard(),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: BottomNavigation(
              currentIndex: 1,
              onHomeTap: () => Get.offNamed(Routes.JOB_SEEKER_HOME),
              onBrowseJobsTap: () {},
              onMyJobsTap: () => Get.offNamed(Routes.JOB_SEEKER_MY_JOBS),
              onInboxTap: () => Get.toNamed(
                Routes.SHARED_INBOX,
                arguments: {'userRole': 'job_seeker'},
              ),
              onProfileTap: () => Get.offNamed(Routes.JOB_SEEKER_PROFILE),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onFilter;

  const _HeaderSection({required this.onBack, required this.onFilter});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  InkWell(
                    borderRadius: BorderRadius.circular(999),
                    onTap: onBack,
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
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Browse Jobs',
                    style: TextStyle(
                      color: Color(0xFF101727),
                      fontSize: 18,
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.w700,
                      height: 1.50,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 48,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            'assets/icons/lucide_search.svg',
                            width: 20,
                            height: 20,
                            colorFilter: const ColorFilter.mode(
                              Color(0xFF99A1AE),
                              BlendMode.srcIn,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'Search jobs...',
                            style: TextStyle(
                              color: Color(0x7F101727),
                              fontSize: 14,
                              fontFamily: 'Arial',
                              fontWeight: FontWeight.w400,
                              height: 1.50,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: onFilter,
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          'assets/icons/lucide_filter.svg',
                          width: 20,
                          height: 20,
                          colorFilter: const ColorFilter.mode(
                            Color(0xFF101727),
                            BlendMode.srcIn,
                          ),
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
    );
  }
}

class _JobCard extends StatelessWidget {
  const _JobCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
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
                    const Text(
                      'Waitstaff for Wedding',
                      style: TextStyle(
                        color: Color(0xFF101828),
                        fontSize: 18,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          height: 26,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEFF6FF),
                            borderRadius: BorderRadius.circular(42),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'Waiter',
                            style: TextStyle(
                              color: Color(0xFF3164E6),
                              fontSize: 12,
                              fontFamily: 'Arial',
                              fontWeight: FontWeight.w400,
                              height: 1.33,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Posted 23 hours ago',
                          style: TextStyle(
                            color: Color(0xFF4A5565),
                            fontSize: 12,
                            fontFamily: 'Arial',
                            fontWeight: FontWeight.w400,
                            height: 1.50,
                            letterSpacing: -0.12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Text(
                    '\$200',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      color: Color(0xFF3164E6),
                      fontSize: 20,
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.w700,
                      height: 1.40,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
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
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/lucide_calendar.svg',
                      width: 16,
                      height: 16,
                      colorFilter: const ColorFilter.mode(
                        Color(0xFF4A5565),
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Jan 14, 2026',
                      style: TextStyle(
                        color: Color(0xFF4A5565),
                        fontSize: 14,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w400,
                        height: 1.50,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/lucide_clock.svg',
                      width: 16,
                      height: 16,
                      colorFilter: const ColorFilter.mode(
                        Color(0xFF4A5565),
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      '09:00 - 13:00',
                      style: TextStyle(
                        color: Color(0xFF4A5565),
                        fontSize: 14,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w400,
                        height: 1.50,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/lucide_map_pin.svg',
                      width: 16,
                      height: 16,
                      colorFilter: const ColorFilter.mode(
                        Color(0xFF4A5565),
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      '3.5 km away',
                      style: TextStyle(
                        color: Color(0xFF4A5565),
                        fontSize: 14,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w400,
                        height: 1.50,
                      ),
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: () => Get.toNamed(Routes.JOB_SEEKER_JOB_DETAILS),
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
                    SvgPicture.asset(
                      'assets/icons/lucide_chevron_right.svg',
                      width: 16,
                      height: 16,
                      colorFilter: const ColorFilter.mode(
                        Color(0xFF3164E6),
                        BlendMode.srcIn,
                      ),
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
