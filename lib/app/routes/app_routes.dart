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
  static const PROFILE = '/profile';
  static const JOBS = '/jobs';
}
