import 'package:get/get.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash_view.dart';
import '../modules/onboarding/bindings/onboarding_binding.dart';
import '../modules/onboarding/views/onboarding_view.dart';
import '../modules/auth/bindings/auth_binding.dart';
import '../modules/auth/views/auth_view.dart';
import '../modules/role_selection/bindings/role_selection_binding.dart';
import '../modules/role_selection/views/role_selection_view.dart';
import '../modules/signup/bindings/signup_binding.dart';
import '../modules/signup/views/signup_view.dart';
import '../modules/otp/bindings/otp_binding.dart';
import '../modules/otp/views/otp_view.dart';
import '../modules/document_upload/bindings/document_upload_binding.dart';
import '../modules/document_upload/views/document_upload_view.dart';
import '../modules/business_document_upload/bindings/business_document_upload_binding.dart';
import '../modules/business_document_upload/views/business_document_upload_view.dart';
import '../modules/select_category/bindings/select_category_binding.dart';
import '../modules/select_category/views/select_category_view.dart';
import '../modules/pending_approval/bindings/pending_approval_binding.dart';
import '../modules/pending_approval/views/pending_approval_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/profile/bindings/profile_binding.dart';
import '../modules/profile/views/profile_view.dart';
import '../modules/jobs/bindings/jobs_binding.dart';
import '../modules/jobs/views/jobs_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.ONBOARDING,
      page: () => const OnboardingView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: _Paths.AUTH,
      page: () => const AuthView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: _Paths.ROLE_SELECTION,
      page: () => const RoleSelectionView(),
      binding: RoleSelectionBinding(),
    ),
    GetPage(
      name: _Paths.SIGNUP,
      page: () => const SignupView(),
      binding: SignupBinding(),
    ),
    GetPage(
      name: _Paths.OTP,
      page: () => const OtpView(),
      binding: OtpBinding(),
    ),
    GetPage(
      name: _Paths.DOCUMENT_UPLOAD,
      page: () => const DocumentUploadView(),
      binding: DocumentUploadBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_DOCUMENT_UPLOAD,
      page: () => const BusinessDocumentUploadView(),
      binding: BusinessDocumentUploadBinding(),
    ),
    GetPage(
      name: _Paths.SELECT_CATEGORY,
      page: () => const SelectCategoryView(),
      binding: SelectCategoryBinding(),
    ),
    GetPage(
      name: _Paths.PENDING_APPROVAL,
      page: () => const PendingApprovalView(),
      binding: PendingApprovalBinding(),
    ),
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: _Paths.JOBS,
      page: () => const JobsView(),
      binding: JobsBinding(),
    ),
  ];
}
