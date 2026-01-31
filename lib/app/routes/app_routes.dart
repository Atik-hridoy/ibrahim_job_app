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
  static const BUSINESS_OWNER_MAIN = _Paths.BUSINESS_OWNER_MAIN;
  static const BUSINESS_OWNER_HOME = _Paths.BUSINESS_OWNER_HOME;
  static const BUSINESS_OWNER_MY_JOBS = _Paths.BUSINESS_OWNER_MY_JOBS;
  static const BUSINESS_OWNER_INBOX = _Paths.BUSINESS_OWNER_INBOX;
  static const BUSINESS_OWNER_PROFILE = _Paths.BUSINESS_OWNER_PROFILE;
  static const BUSINESS_OWNER_CHAT = _Paths.BUSINESS_OWNER_CHAT;
  static const BUSINESS_OWNER_POST_JOB = _Paths.BUSINESS_OWNER_POST_JOB;
  static const BUSINESS_OWNER_TODAYS_WORK = _Paths.BUSINESS_OWNER_TODAYS_WORK;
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
  static const BUSINESS_OWNER_MAIN = '/business-owner-main';
  static const BUSINESS_OWNER_HOME = '/business-owner-home';
  static const BUSINESS_OWNER_MY_JOBS = '/business-owner-my-jobs';
  static const BUSINESS_OWNER_INBOX = '/business-owner-inbox';
  static const BUSINESS_OWNER_PROFILE = '/business-owner-profile';
  static const BUSINESS_OWNER_CHAT = '/business-owner-chat';
  static const BUSINESS_OWNER_POST_JOB = '/business-owner-post-job';
  static const BUSINESS_OWNER_TODAYS_WORK = '/business-owner-todays-work';
  static const PROFILE = '/profile';
  static const JOBS = '/jobs';
}
