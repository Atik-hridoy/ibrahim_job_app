import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../controllers/document_upload_controller.dart';
import '../widgets/upload_card.dart';
import '../../../core/utils/assets.dart';

class DocumentUploadView extends GetView<DocumentUploadController> {
  const DocumentUploadView({super.key});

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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 60),
              // Title
              Text(
                'Upload Documents',
                style: TextStyle(
                  color: Color(0xFF101727),
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              // Subtitle
              Text(
                'Verify your identity to get started',
                style: TextStyle(
                  color: Color(0xFF697282),
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 40),
              // National ID / Passport
              Text(
                'National ID / Passport',
                style: TextStyle(
                  color: Color(0xFF354152),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              UploadCard(
                iconImagePath: Assets.uploadIcon,
                title: 'Upload front side',
                buttonText: 'Choose File',
                onTap: controller.uploadNationalId,
                fileObservable: controller.nationalIdFile,
              ),
              const SizedBox(height: 32),
              // Selfie Photo
              Text(
                'Selfie Photo',
                style: TextStyle(
                  color: Color(0xFF354152),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              UploadCard(
                icon: Icons.camera_alt,
                title: 'Take a clear photo of yourself',
                buttonText: 'Take Photo',
                onTap: controller.takeSelfie,
                fileObservable: controller.selfieFile,
              ),
              const SizedBox(height: 32),
              // Certificate
              Text(
                'Certificate',
                style: TextStyle(
                  color: Color(0xFF354152),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              UploadCard(
                icon: Icons.description,
                title: 'Upload Certificate',
                buttonText: 'Choose File',
                onTap: controller.uploadCertificate,
                fileObservable: controller.certificateFile,
                isOptional: true,
              ),
              const SizedBox(height: 40),
              // Continue button
              Obx(
                () => GestureDetector(
                  onTap: controller.isLoading.value
                      ? null
                      : controller.continueToHome,
                  child: Container(
                    width: double.infinity,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Color(0xFF3164E6),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: controller.isLoading.value
                          ? SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : Text(
                              'Continue',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
