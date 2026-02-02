part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const SPLASH = _Paths.SPLASH;
  static const ONBOARDING = _Paths.ONBOARDING;
  static const AUTH = _Paths.AUTH;
  static const ROLE_SELECTION = _Paths.ROLE_SELECTION;
  static const SIGNUP = _Paths.SIGNUP;
  static const OTP = _Paths.OTP;
  static const DOCUMENT_UPLOAD = _Paths.DOCUMENT_UPLOAD;
  static const BUSINESS_DOCUMENT_UPLOAD = _Paths.BUSINESS_DOCUMENT_UPLOAD;
  static const SELECT_CATEGORY = _Paths.SELECT_CATEGORY;
  static const PENDING_APPROVAL = _Paths.PENDING_APPROVAL;
  static const HOME = _Paths.HOME;
  static const JOB_SEEKER_HOME = _Paths.JOB_SEEKER_HOME;
  static const JOB_SEEKER_WALLET = _Paths.JOB_SEEKER_WALLET;
  static const JOB_SEEKER_WITHDRAW = _Paths.JOB_SEEKER_WITHDRAW;
  static const JOB_SEEKER_BROWSE_JOBS = _Paths.JOB_SEEKER_BROWSE_JOBS;
  static const JOB_SEEKER_MY_JOBS = _Paths.JOB_SEEKER_MY_JOBS;
  static const JOB_SEEKER_INBOX = _Paths.JOB_SEEKER_INBOX;
  static const JOB_SEEKER_PROFILE = _Paths.JOB_SEEKER_PROFILE;
  static const JOB_SEEKER_PERSONAL_INFO = _Paths.JOB_SEEKER_PERSONAL_INFO;
  static const JOB_SEEKER_JOB_PREFERENCES = _Paths.JOB_SEEKER_JOB_PREFERENCES;
  static const JOB_SEEKER_NOTIFICATION_SETTINGS =
      _Paths.JOB_SEEKER_NOTIFICATION_SETTINGS;
  static const JOB_SEEKER_JOB_DETAILS = _Paths.JOB_SEEKER_JOB_DETAILS;
  static const JOB_SEEKER_MY_JOB_DETAILS = _Paths.JOB_SEEKER_MY_JOB_DETAILS;
  static const JOB_SEEKER_ATTENDANCE = _Paths.JOB_SEEKER_ATTENDANCE;
  static const JOB_SEEKER_JOB_COMPLETION = _Paths.JOB_SEEKER_JOB_COMPLETION;
  static const JOB_SEEKER_MAP_VIEW = _Paths.JOB_SEEKER_MAP_VIEW;
  static const JOB_SEEKER_FILTER = _Paths.JOB_SEEKER_FILTER;
  static const JOB_SEEKER_NOTIFICATIONS = _Paths.JOB_SEEKER_NOTIFICATIONS;
  static const SHARED_INBOX = _Paths.SHARED_INBOX;
  static const SHARED_CHAT = _Paths.SHARED_CHAT;
  static const BUSINESS_OWNER_MAIN = _Paths.BUSINESS_OWNER_MAIN;
  static const BUSINESS_OWNER_HOME = _Paths.BUSINESS_OWNER_HOME;
  static const BUSINESS_OWNER_MY_JOBS = _Paths.BUSINESS_OWNER_MY_JOBS;
  static const BUSINESS_OWNER_INBOX = _Paths.BUSINESS_OWNER_INBOX;
  static const BUSINESS_OWNER_PROFILE = _Paths.BUSINESS_OWNER_PROFILE;
  static const BUSINESS_OWNER_CHAT = _Paths.BUSINESS_OWNER_CHAT;
  static const BUSINESS_OWNER_POST_JOB = _Paths.BUSINESS_OWNER_POST_JOB;
  static const BUSINESS_OWNER_TODAYS_WORK = _Paths.BUSINESS_OWNER_TODAYS_WORK;
  static const BUSINESS_OWNER_WORK_DETAILS = _Paths.BUSINESS_OWNER_WORK_DETAILS;
  static const BUSINESS_OWNER_MY_JOBS_LIST = _Paths.BUSINESS_OWNER_MY_JOBS_LIST;
  static const BUSINESS_OWNER_JOB_DETAILS = _Paths.BUSINESS_OWNER_JOB_DETAILS;
  static const BUSINESS_OWNER_ASSIGNED_WORKERS =
      _Paths.BUSINESS_OWNER_ASSIGNED_WORKERS;
  static const BUSINESS_OWNER_MY_WORKERS = _Paths.BUSINESS_OWNER_MY_WORKERS;
  static const BUSINESS_OWNER_WORKER_PROFILE =
      _Paths.BUSINESS_OWNER_WORKER_PROFILE;
  static const BUSINESS_OWNER_PERSONAL_INFO =
      _Paths.BUSINESS_OWNER_PERSONAL_INFO;
  static const BUSINESS_OWNER_SECURITY = _Paths.BUSINESS_OWNER_SECURITY;
  static const BUSINESS_OWNER_NOTIFICATION_SETTINGS =
      _Paths.BUSINESS_OWNER_NOTIFICATION_SETTINGS;
  static const BUSINESS_OWNER_PAYMENT_METHOD =
      _Paths.BUSINESS_OWNER_PAYMENT_METHOD;
  static const BUSINESS_OWNER_SUPPORT_CHAT = _Paths.BUSINESS_OWNER_SUPPORT_CHAT;
  static const BUSINESS_OWNER_FAQ = _Paths.BUSINESS_OWNER_FAQ;
  static const BUSINESS_OWNER_ABOUT_US = _Paths.BUSINESS_OWNER_ABOUT_US;
  static const BUSINESS_OWNER_PRIVACY_POLICY =
      _Paths.BUSINESS_OWNER_PRIVACY_POLICY;
  static const BUSINESS_OWNER_TERMS_CONDITIONS =
      _Paths.BUSINESS_OWNER_TERMS_CONDITIONS;
  static const BUSINESS_OWNER_CONTACT_US = _Paths.BUSINESS_OWNER_CONTACT_US;
  static const BUSINESS_OWNER_LANGUAGE = _Paths.BUSINESS_OWNER_LANGUAGE;
  static const BUSINESS_OWNER_REVIEWS = _Paths.BUSINESS_OWNER_REVIEWS;
  static const PROFILE = _Paths.PROFILE;
  static const JOBS = _Paths.JOBS;
}

abstract class _Paths {
  _Paths._();
  static const SPLASH = '/splash';
  static const ONBOARDING = '/onboarding';
  static const AUTH = '/auth';
  static const ROLE_SELECTION = '/role-selection';
  static const SIGNUP = '/signup';
  static const OTP = '/otp';
  static const DOCUMENT_UPLOAD = '/document-upload';
  static const BUSINESS_DOCUMENT_UPLOAD = '/business-document-upload';
  static const SELECT_CATEGORY = '/select-category';
  static const PENDING_APPROVAL = '/pending-approval';
  static const HOME = '/home';
  static const JOB_SEEKER_HOME = '/job-seeker-home';
  static const JOB_SEEKER_WALLET = '/job-seeker-wallet';
  static const JOB_SEEKER_WITHDRAW = '/job-seeker-withdraw';
  static const JOB_SEEKER_BROWSE_JOBS = '/job-seeker-browse-jobs';
  static const JOB_SEEKER_MY_JOBS = '/job-seeker-my-jobs';
  static const JOB_SEEKER_INBOX = '/job-seeker-inbox';
  static const JOB_SEEKER_PROFILE = '/job-seeker-profile';
  static const JOB_SEEKER_PERSONAL_INFO = '/job-seeker-personal-info';
  static const JOB_SEEKER_JOB_PREFERENCES = '/job-seeker-job-preferences';
  static const JOB_SEEKER_NOTIFICATION_SETTINGS =
      '/job-seeker-notification-settings';
  static const JOB_SEEKER_JOB_DETAILS = '/job-seeker-job-details';
  static const JOB_SEEKER_MY_JOB_DETAILS = '/job-seeker-my-job-details';
  static const JOB_SEEKER_ATTENDANCE = '/job-seeker-attendance';
  static const JOB_SEEKER_JOB_COMPLETION = '/job-seeker-job-completion';
  static const JOB_SEEKER_MAP_VIEW = '/job-seeker-map-view';
  static const JOB_SEEKER_FILTER = '/job-seeker-filter';
  static const JOB_SEEKER_NOTIFICATIONS = '/job-seeker-notifications';
  static const SHARED_INBOX = '/shared-inbox';
  static const SHARED_CHAT = '/shared-chat';
  static const BUSINESS_OWNER_MAIN = '/business-owner-main';
  static const BUSINESS_OWNER_HOME = '/business-owner-home';
  static const BUSINESS_OWNER_MY_JOBS = '/business-owner-my-jobs';
  static const BUSINESS_OWNER_INBOX = '/business-owner-inbox';
  static const BUSINESS_OWNER_PROFILE = '/business-owner-profile';
  static const BUSINESS_OWNER_CHAT = '/business-owner-chat';
  static const BUSINESS_OWNER_POST_JOB = '/business-owner-post-job';
  static const BUSINESS_OWNER_TODAYS_WORK = '/business-owner-todays-work';
  static const BUSINESS_OWNER_WORK_DETAILS = '/business-owner-work-details';
  static const BUSINESS_OWNER_MY_JOBS_LIST = '/business-owner-my-jobs-list';
  static const BUSINESS_OWNER_JOB_DETAILS = '/business-owner-job-details';
  static const BUSINESS_OWNER_ASSIGNED_WORKERS =
      '/business-owner-assigned-workers';
  static const BUSINESS_OWNER_MY_WORKERS = '/business-owner-my-workers';
  static const BUSINESS_OWNER_WORKER_PROFILE = '/business-owner-worker-profile';
  static const BUSINESS_OWNER_PERSONAL_INFO = '/business-owner-personal-info';
  static const BUSINESS_OWNER_SECURITY = '/business-owner-security';
  static const BUSINESS_OWNER_NOTIFICATION_SETTINGS =
      '/business-owner-notification-settings';
  static const BUSINESS_OWNER_PAYMENT_METHOD = '/business-owner-payment-method';
  static const BUSINESS_OWNER_SUPPORT_CHAT = '/business-owner-support-chat';
  static const BUSINESS_OWNER_FAQ = '/business-owner-faq';
  static const BUSINESS_OWNER_ABOUT_US = '/business-owner-about-us';
  static const BUSINESS_OWNER_PRIVACY_POLICY = '/business-owner-privacy-policy';
  static const BUSINESS_OWNER_TERMS_CONDITIONS =
      '/business-owner-terms-conditions';
  static const BUSINESS_OWNER_CONTACT_US = '/business-owner-contact-us';
  static const BUSINESS_OWNER_LANGUAGE = '/business-owner-language';
  static const BUSINESS_OWNER_REVIEWS = '/business-owner-reviews';
  static const PROFILE = '/profile';
  static const JOBS = '/jobs';
}
