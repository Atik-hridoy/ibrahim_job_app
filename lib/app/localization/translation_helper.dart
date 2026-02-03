/// Helper utilities for working with translations
library translation_helper;

import 'package:get/get.dart';
import 'translation_keys.dart';

/// Extension on String for easy translation access
extension TranslationExtension on String {
  /// Translate this string using GetX
  String get translate => tr;
  
  /// Translate with parameters
  String translateWith(Map<String, String> params) => trParams(params);
  
  /// Translate with plural
  String translatePlural(String key, int count) => trPlural(key, count);
}

/// Helper class for common translation operations
class TranslationHelper {
  /// Get translated text with fallback
  static String getTranslation(String key, {String? fallback}) {
    final translated = key.tr;
    if (translated == key && fallback != null) {
      return fallback;
    }
    return translated;
  }
  
  /// Get translated text with parameters
  static String getTranslationWithParams(
    String key,
    Map<String, String> params, {
    String? fallback,
  }) {
    final translated = key.trParams(params);
    if (translated == key && fallback != null) {
      return fallback;
    }
    return translated;
  }
  
  /// Format currency with locale
  static String formatCurrency(double amount, {String? symbol}) {
    // You can integrate with intl package for proper currency formatting
    final currencySymbol = symbol ?? '\$';
    return '$currencySymbol${amount.toStringAsFixed(2)}';
  }
  
  /// Format date with locale
  static String formatDate(DateTime date) {
    // You can integrate with intl package for proper date formatting
    return '${date.day}/${date.month}/${date.year}';
  }
  
  /// Get validation message
  static String getValidationMessage(String type, {Map<String, String>? params}) {
    switch (type) {
      case 'required':
        return TranslationKeys.fieldRequired.tr;
      case 'email':
        return TranslationKeys.invalidEmail.tr;
      case 'phone':
        return TranslationKeys.invalidPhone.tr;
      case 'password':
        return TranslationKeys.passwordTooShort.tr;
      case 'match':
        return TranslationKeys.passwordsNotMatch.tr;
      default:
        return TranslationKeys.error.tr;
    }
  }
  
  /// Get error message
  static String getErrorMessage(String type) {
    switch (type) {
      case 'network':
        return TranslationKeys.noInternetConnection.tr;
      case 'server':
        return TranslationKeys.serverError.tr;
      case 'notfound':
        return TranslationKeys.notFound.tr;
      case 'unauthorized':
        return TranslationKeys.unauthorized.tr;
      case 'forbidden':
        return TranslationKeys.forbidden.tr;
      default:
        return TranslationKeys.somethingWentWrong.tr;
    }
  }
  
  /// Get success message
  static String getSuccessMessage(String type) {
    switch (type) {
      case 'profile':
        return TranslationKeys.profileUpdated.tr;
      case 'job_applied':
        return TranslationKeys.jobApplied.tr;
      case 'job_saved':
        return TranslationKeys.jobSaved.tr;
      case 'message':
        return TranslationKeys.messageSent.tr;
      case 'review':
        return TranslationKeys.reviewSubmitted.tr;
      case 'password':
        return TranslationKeys.passwordChanged.tr;
      default:
        return TranslationKeys.success.tr;
    }
  }
  
  /// Get job status translation
  static String getJobStatus(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return TranslationKeys.pending.tr;
      case 'approved':
        return TranslationKeys.approved.tr;
      case 'rejected':
        return TranslationKeys.rejected.tr;
      case 'in_progress':
        return TranslationKeys.inProgress.tr;
      case 'completed':
        return TranslationKeys.completed.tr;
      case 'cancelled':
        return TranslationKeys.cancelled.tr;
      default:
        return status;
    }
  }
  
  /// Get time-based greeting
  static String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good Morning'; // Add to translation keys if needed
    } else if (hour < 17) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }
  
  /// Get relative time (e.g., "2 hours ago")
  static String getRelativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);
    
    if (difference.inDays > 365) {
      return '${(difference.inDays / 365).floor()} years ago';
    } else if (difference.inDays > 30) {
      return '${(difference.inDays / 30).floor()} months ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} days ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hours ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minutes ago';
    } else {
      return 'Just now';
    }
  }
}

/// Mixin for easy translation access in controllers
mixin TranslationMixin {
  String tr(String key) => key.tr;
  
  String trParams(String key, Map<String, String> params) => key.trParams(params);
  
  String trPlural(String key, int count) => key.trPlural(key, count);
  
  String getValidation(String type) => TranslationHelper.getValidationMessage(type);
  
  String getError(String type) => TranslationHelper.getErrorMessage(type);
  
  String getSuccess(String type) => TranslationHelper.getSuccessMessage(type);
}
