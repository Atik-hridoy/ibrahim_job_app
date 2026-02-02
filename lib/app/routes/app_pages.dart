import 'package:get/get.dart';
import 'package:job_app_by_ibrahim/app/modules/job_seeker/job_details/bindings/job_seeker_job_details_binding.dart';
import 'package:job_app_by_ibrahim/app/modules/job_seeker/job_details/views/job_seeker_job_details_view.dart';
import 'package:job_app_by_ibrahim/app/modules/job_seeker/my_job_details/bindings/job_seeker_my_job_details_binding.dart';
import 'package:job_app_by_ibrahim/app/modules/job_seeker/my_job_details/views/job_seeker_my_job_details_view.dart';
import 'package:job_app_by_ibrahim/app/modules/job_seeker/attendance/bindings/attendance_binding.dart';
import 'package:job_app_by_ibrahim/app/modules/job_seeker/attendance/views/attendance_view.dart';
import 'package:job_app_by_ibrahim/app/modules/job_seeker/job_completion/bindings/job_completion_binding.dart';
import 'package:job_app_by_ibrahim/app/modules/job_seeker/job_completion/views/job_completion_view.dart';
import 'package:job_app_by_ibrahim/app/modules/job_seeker/map_view/bindings/map_view_binding.dart';
import 'package:job_app_by_ibrahim/app/modules/job_seeker/map_view/views/map_view.dart';
import 'package:job_app_by_ibrahim/app/modules/job_seeker/filter/bindings/job_seeker_filter_binding.dart';
import 'package:job_app_by_ibrahim/app/modules/job_seeker/filter/views/job_seeker_filter_view.dart';
import '../modules/job_seeker/notifications/bindings/notifications_binding.dart';
import '../modules/job_seeker/notifications/views/notifications_view.dart';
import '../modules/shared/inbox/bindings/shared_inbox_binding.dart';
import '../modules/shared/inbox/views/shared_inbox_view.dart';
import '../modules/shared/chat/bindings/shared_chat_binding.dart';
import '../modules/shared/chat/views/shared_chat_view.dart';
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
import '../modules/job_seeker/home/bindings/job_seeker_home_binding.dart';
import '../modules/job_seeker/home/views/job_seeker_home_view.dart';
import '../modules/job_seeker/wallet/bindings/job_seeker_wallet_binding.dart';
import '../modules/job_seeker/wallet/views/job_seeker_wallet_view.dart';
import '../modules/job_seeker/browse_jobs/bindings/job_seeker_browse_jobs_binding.dart';
import '../modules/job_seeker/browse_jobs/views/job_seeker_browse_jobs_view.dart';
import '../modules/job_seeker/my_jobs/bindings/job_seeker_my_jobs_binding.dart';
import '../modules/job_seeker/my_jobs/views/job_seeker_my_jobs_view.dart';
import '../modules/job_seeker/inbox/bindings/job_seeker_inbox_binding.dart';
import '../modules/job_seeker/inbox/views/job_seeker_inbox_view.dart';
import '../modules/job_seeker/profile/bindings/job_seeker_profile_binding.dart';
import '../modules/job_seeker/profile/views/job_seeker_profile_view.dart';
import '../modules/job_seeker/personal_info/bindings/personal_info_binding.dart';
import '../modules/job_seeker/personal_info/views/personal_info_view.dart'
    as job_seeker_personal_info;
import '../modules/job_seeker/job_preferences/bindings/job_preferences_binding.dart';
import '../modules/job_seeker/job_preferences/views/job_preferences_view.dart';
import '../modules/job_seeker/notification_settings/bindings/notification_settings_binding.dart';
import '../modules/job_seeker/notification_settings/views/notification_settings_view.dart';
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
import '../modules/business_owner/assigned_workers/bindings/assigned_workers_binding.dart';
import '../modules/business_owner/assigned_workers/views/assigned_workers_view.dart';
import '../modules/business_owner/my_workers/bindings/my_workers_binding.dart';
import '../modules/business_owner/my_workers/views/my_workers_view.dart';
import '../modules/business_owner/worker_profile/bindings/worker_profile_binding.dart';
import '../modules/business_owner/worker_profile/views/worker_profile_view.dart';
import '../modules/business_owner/personal_info/bindings/personal_info_binding.dart';
import '../modules/business_owner/personal_info/views/personal_info_view.dart';
import '../modules/business_owner/security/bindings/security_binding.dart';
import '../modules/business_owner/security/views/security_view.dart';
import '../modules/business_owner/payment_method/bindings/payment_method_binding.dart';
import '../modules/business_owner/payment_method/views/payment_method_view.dart';
import '../modules/business_owner/support_chat/bindings/support_chat_binding.dart';
import '../modules/business_owner/support_chat/views/support_chat_view.dart';
import '../modules/business_owner/faq/bindings/faq_binding.dart';
import '../modules/business_owner/faq/views/faq_view.dart';
import '../modules/business_owner/about_us/bindings/about_us_binding.dart';
import '../modules/business_owner/about_us/views/about_us_view.dart';
import '../modules/business_owner/privacy_policy/bindings/privacy_policy_binding.dart';
import '../modules/business_owner/privacy_policy/views/privacy_policy_view.dart';
import '../modules/business_owner/terms_conditions/bindings/terms_conditions_binding.dart';
import '../modules/business_owner/terms_conditions/views/terms_conditions_view.dart';
import '../modules/business_owner/contact_us/bindings/contact_us_binding.dart';
import '../modules/business_owner/contact_us/views/contact_us_view.dart';
import '../modules/business_owner/language/bindings/language_binding.dart';
import '../modules/business_owner/language/views/language_view.dart';
import '../modules/business_owner/reviews/bindings/reviews_binding.dart';
import '../modules/business_owner/reviews/views/reviews_view.dart';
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
      name: _Paths.PROFILE,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),

    GetPage(
      name: _Paths.JOB_SEEKER_HOME,
      page: () => const JobSeekerHomeView(),
      binding: JobSeekerHomeBinding(),
      transition: Transition.noTransition,
    ),

    GetPage(
      name: _Paths.JOB_SEEKER_WALLET,
      page: () => const JobSeekerWalletView(),
      binding: JobSeekerWalletBinding(),
    ),

    GetPage(
      name: _Paths.JOB_SEEKER_BROWSE_JOBS,
      page: () => const JobSeekerBrowseJobsView(),
      binding: JobSeekerBrowseJobsBinding(),
      transition: Transition.noTransition,
    ),

    GetPage(
      name: _Paths.JOB_SEEKER_MY_JOBS,
      page: () => const JobSeekerMyJobsView(),
      binding: JobSeekerMyJobsBinding(),
      transition: Transition.noTransition,
    ),

    GetPage(
      name: _Paths.JOB_SEEKER_INBOX,
      page: () => const JobSeekerInboxView(),
      binding: JobSeekerInboxBinding(),
      transition: Transition.noTransition,
    ),

    GetPage(
      name: _Paths.JOB_SEEKER_PROFILE,
      page: () => const JobSeekerProfileView(),
      binding: JobSeekerProfileBinding(),
      transition: Transition.noTransition,
    ),
    GetPage(
      name: _Paths.JOB_SEEKER_PERSONAL_INFO,
      page: () => const job_seeker_personal_info.PersonalInfoView(),
      binding: PersonalInfoBinding(),
    ),
    GetPage(
      name: _Paths.JOB_SEEKER_JOB_PREFERENCES,
      page: () => const JobPreferencesView(),
      binding: JobPreferencesBinding(),
    ),
    GetPage(
      name: _Paths.JOB_SEEKER_NOTIFICATION_SETTINGS,
      page: () => const NotificationSettingsView(),
      binding: NotificationSettingsBinding(),
    ),
    GetPage(
      name: _Paths.JOB_SEEKER_JOB_DETAILS,
      page: () => const JobSeekerJobDetailsView(),
      binding: JobSeekerJobDetailsBinding(),
    ),
    GetPage(
      name: _Paths.JOB_SEEKER_MY_JOB_DETAILS,
      page: () => const JobSeekerMyJobDetailsView(),
      binding: JobSeekerMyJobDetailsBinding(),
    ),
    GetPage(
      name: _Paths.JOB_SEEKER_ATTENDANCE,
      page: () => const AttendanceView(),
      binding: AttendanceBinding(),
    ),
    GetPage(
      name: _Paths.JOB_SEEKER_JOB_COMPLETION,
      page: () => const JobCompletionView(),
      binding: JobCompletionBinding(),
    ),
    GetPage(
      name: _Paths.JOB_SEEKER_MAP_VIEW,
      page: () => const MapView(),
      binding: MapViewBinding(),
    ),
    GetPage(
      name: _Paths.JOB_SEEKER_FILTER,
      page: () => const JobSeekerFilterView(),
      binding: JobSeekerFilterBinding(),
    ),
    GetPage(
      name: _Paths.JOB_SEEKER_NOTIFICATIONS,
      page: () => const NotificationsView(),
      binding: NotificationsBinding(),
    ),
    GetPage(
      name: _Paths.SHARED_INBOX,
      page: () => const SharedInboxView(),
      binding: SharedInboxBinding(),
      transition: Transition.noTransition,
    ),
    GetPage(
      name: _Paths.SHARED_CHAT,
      page: () => const SharedChatView(),
      binding: SharedChatBinding(),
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
      page: () => const JobSeekerJobDetailsView(),
      binding: JobDetailsBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_OWNER_ASSIGNED_WORKERS,
      page: () => const AssignedWorkersView(),
      binding: AssignedWorkersBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_OWNER_MY_WORKERS,
      page: () => const MyWorkersView(),
      binding: MyWorkersBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_OWNER_WORKER_PROFILE,
      page: () => const WorkerProfileView(),
      binding: WorkerProfileBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_OWNER_PERSONAL_INFO,
      page: () => const PersonalInfoView(),
      binding: BusinessOwnerPersonalInfoBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_OWNER_SECURITY,
      page: () => const SecurityView(),
      binding: SecurityBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_OWNER_NOTIFICATION_SETTINGS,
      page: () => const NotificationSettingsView(),
      binding: NotificationSettingsBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_OWNER_PAYMENT_METHOD,
      page: () => const PaymentMethodView(),
      binding: PaymentMethodBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_OWNER_SUPPORT_CHAT,
      page: () => const SupportChatView(),
      binding: SupportChatBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_OWNER_FAQ,
      page: () => const FaqView(),
      binding: FaqBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_OWNER_ABOUT_US,
      page: () => const AboutUsView(),
      binding: AboutUsBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_OWNER_PRIVACY_POLICY,
      page: () => const PrivacyPolicyView(),
      binding: PrivacyPolicyBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_OWNER_TERMS_CONDITIONS,
      page: () => const TermsConditionsView(),
      binding: TermsConditionsBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_OWNER_CONTACT_US,
      page: () => const ContactUsView(),
      binding: ContactUsBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_OWNER_LANGUAGE,
      page: () => const LanguageView(),
      binding: LanguageBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_OWNER_REVIEWS,
      page: () => const ReviewsView(),
      binding: ReviewsBinding(),
    ),
  ];
}
