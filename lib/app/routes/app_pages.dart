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
import '../modules/profile/bindings/profile_binding.dart';
import '../modules/profile/views/profile_view.dart';
// import '../modules/job_seeker/home/bindings/job_seeker_home_binding.dart';
// import '../modules/job_seeker/home/views/job_seeker_home_view.dart';
import '../modules/business_owner/main/bindings/business_owner_main_binding.dart';
import '../modules/business_owner/main/views/business_owner_main_view.dart';
import '../modules/business_owner/chat/bindings/chat_binding.dart';
import '../modules/business_owner/chat/views/chat_view.dart';
import '../modules/business_owner/post_job/bindings/post_job_binding.dart';
import '../modules/business_owner/post_job/views/post_job_view.dart';
import '../modules/business_owner/todays_work/bindings/todays_work_binding.dart';
import '../modules/business_owner/todays_work/views/todays_work_view.dart';
import '../modules/business_owner/work_details/bindings/work_details_binding.dart';
import '../modules/business_owner/work_details/views/work_details_view.dart';
import '../modules/business_owner/my_jobs/bindings/my_jobs_binding.dart';
import '../modules/business_owner/my_jobs/views/my_jobs_view.dart';
import '../modules/business_owner/job_details/bindings/job_details_binding.dart';
import '../modules/business_owner/job_details/views/job_details_view.dart';
part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.BUSINESS_OWNER_MAIN;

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
      name: _Paths.PROFILE,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),

    GetPage(
      name: _Paths.BUSINESS_OWNER_MAIN,
      page: () => const BusinessOwnerMainView(),
      binding: BusinessOwnerMainBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_OWNER_CHAT,
      page: () => const ChatView(),
      binding: ChatBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_OWNER_POST_JOB,
      page: () => const PostJobView(),
      binding: PostJobBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_OWNER_TODAYS_WORK,
      page: () => const TodaysWorkView(),
      binding: TodaysWorkBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_OWNER_WORK_DETAILS,
      page: () => const WorkDetailsView(),
      binding: WorkDetailsBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_OWNER_MY_JOBS_LIST,
      page: () => const MyJobsView(),
      binding: MyJobsBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_OWNER_JOB_DETAILS,
      page: () => const JobDetailsView(),
      binding: JobDetailsBinding(),
    ),
  ];
}
