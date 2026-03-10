import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../controllers/role_selection_controller.dart';
import '../widgets/role_card.dart';
import '../../../core/utils/assets.dart';
import '../../../localization/translation_keys.dart';

class RoleSelectionView extends GetView<RoleSelectionController> {
  const RoleSelectionView({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        color: Colors.white,
        child: Stack(
          children: [
            // Back button
            Positioned(
              left: 24,
              top: 70,
              child: GestureDetector(
                onTap: () => Get.back(),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: ShapeDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(41073000),
                    ),
                  ),
                  child: Icon(
                    Icons.arrow_back,
                    color: Colors.black,
                    size: 20,
                  ),
                ),
              ),
            ),
            // Logo
            Positioned(
              left: 168.50,
              top: 125,
              child: SizedBox(
                width: 90,
                height: 58,
                child: Image.asset(
                  Assets.signupLogo,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      decoration: BoxDecoration(
                        color: Color(0xFF3164E6),
                      ),
                      child: Icon(
                        Icons.work,
                        color: Colors.white,
                        size: 40,
                      ),
                    );
                  },
                ),
              ),
            ),
            // Main content
            Positioned(
              left: 23,
              right: 23,
              top: 207,
              child: Column(
                children: [
                  // Title
                  SizedBox(
                    width: 325,
                    child: Text(
                      TranslationKeys.selectRole.tr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF3164E6),
                        fontSize: 30,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                        height: 1.20,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  // Subtitle
                  SizedBox(
                    width: 339,
                    child: Text(
                      'how_do_you_want_to_use_xtra'.tr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF697282),
                        fontSize: 16,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w400,
                        height: 1.50,
                      ),
                    ),
                  ),
                  const SizedBox(height: 63),
                  // Role cards
                  Obx(
                    () => RoleCard(
                      title: TranslationKeys.jobSeeker.tr,
                      description: 'find_nearby_jobs_and_get_paid_securely'.tr,
                      icon: Icons.person_search,
                      iconColor: Color(0xFFDBEAFE),
                      isSelected: controller.selectedRole.value == 'job_seeker',
                      onTap: () => controller.selectRole('job_seeker'),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Obx(
                    () => RoleCard(
                      title: TranslationKeys.businessOwner.tr,
                      description: 'post_jobs_hire_workers'.tr,
                      iconImage: Assets.businessOwnerLogo,
                      iconColor: Color(0xFFFFFBEB),
                      isSelected:
                          controller.selectedRole.value == 'business_owner',
                      onTap: () => controller.selectRole('business_owner'),
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Continue button
                  GestureDetector(
                    onTap: controller.continueToOtp,
                    child: Container(
                      width: 380,
                      height: 48,
                      decoration: ShapeDecoration(
                        color: Color(0xFF3164E6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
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
                      child: Center(
                        child: Text(
                          TranslationKeys.continueText.tr,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontFamily: 'Arial',
                            fontWeight: FontWeight.w700,
                            height: 1.50,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
