import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/job_seeker_my_job_details_controller.dart';
import '../widgets/job_details_header.dart';
import '../widgets/job_hero_section.dart';
import '../widgets/location_section.dart';
import '../widgets/description_section.dart';
import '../widgets/requirements_section.dart';
import '../widgets/contact_section.dart';
import '../widgets/action_buttons.dart';

class JobSeekerMyJobDetailsView
    extends GetView<JobSeekerMyJobDetailsController> {
  const JobSeekerMyJobDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            children: [
              JobDetailsHeader(
                status: controller.status,
              ),
              JobHeroSection(
                title: controller.jobTitle,
                category: controller.category,
                status: controller.status,
                price: controller.price,
                date: controller.date,
                duration: controller.duration,
                time: controller.time,
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    LocationSection(
                      location: controller.location,
                      address: controller.address,
                      distance: controller.distance,
                      isReadyToStart: controller.isReadyToStart,
                      isActive: controller.isActive,
                      onGetDirections: controller.onGetDirections,
                      onCheckIn: controller.onCheckIn,
                      onCheckOut: controller.isActive ? controller.onCheckOut : null,
                    ),
                    const SizedBox(height: 16),
                    DescriptionSection(
                      description: controller.description,
                    ),
                    const SizedBox(height: 16),
                    RequirementsSection(
                      requirements: controller.requirements,
                    ),
                    const SizedBox(height: 16),
                    ContactSection(
                      name: controller.contactName,
                      rating: controller.contactRating,
                      hireRate: controller.contactHireRate,
                    ),
                    const SizedBox(height: 16),
                    ActionButtons(
                      onSendMessage: controller.onSendMessage,
                      onCancelJob: controller.onCancelJob,
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
