import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    print('[SPLASH] Controller initialized');
    navigateToOnboarding();
  }

  void navigateToOnboarding() {
    print('[SPLASH] Starting 2 second timer...');
    Future.delayed(const Duration(seconds: 2), () {
      Get.offNamed(Routes.ONBOARDING);
    });
  }
}
