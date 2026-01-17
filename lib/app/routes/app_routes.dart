part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const SPLASH = _Paths.SPLASH;
  static const ONBOARDING = _Paths.ONBOARDING;
  static const AUTH = _Paths.AUTH;
  static const OTP = _Paths.OTP;
  static const HOME = _Paths.HOME;
  static const PROFILE = _Paths.PROFILE;
  static const JOBS = _Paths.JOBS;
}

abstract class _Paths {
  _Paths._();
  static const SPLASH = '/splash';
  static const ONBOARDING = '/onboarding';
  static const AUTH = '/auth';
  static const OTP = '/otp';
  static const HOME = '/home';
  static const PROFILE = '/profile';
  static const JOBS = '/jobs';
}
