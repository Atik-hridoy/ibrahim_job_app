import 'package:get/get.dart';

class FaqController extends GetxController {
  final expandedItems = <String>{}.obs;

  final faqCategories = [
    {
      'title': 'GETTING STARTED',
      'items': [
        {
          'question': 'How do I create an account?',
          'answer':
              'Download the Xtra app, tap "Sign Up", and follow the registration process. You\'ll need to provide basic information, select your job preferences, and complete identity verification.',
        },
        {
          'question': 'What documents do I need to work?',
          'answer': 'You need a valid ID and work authorization documents.',
        },
        {
          'question': 'How long does verification take?',
          'answer': 'Verification typically takes 24-48 hours.',
        },
      ],
    },
    {
      'title': 'FINDING & APPLYING FOR JOBS',
      'items': [
        {
          'question': 'How do I find jobs that match my skills?',
          'answer': 'Use the job search filters to match your skills and preferences.',
        },
        {
          'question': 'Can I apply for multiple jobs?',
          'answer': 'Yes, you can apply for multiple jobs at once.',
        },
        {
          'question': 'What happens after I apply?',
          'answer': 'You\'ll receive a notification when the employer reviews your application.',
        },
      ],
    },
    {
      'title': 'WORKING & CHECK-IN',
      'items': [
        {
          'question': 'How do I check in for a job?',
          'answer': 'Use the check-in button when you arrive at the job location.',
        },
        {
          'question': 'What if I\'m running late?',
          'answer': 'Contact the employer immediately through the app.',
        },
        {
          'question': 'Can I leave early from a job?',
          'answer': 'You must complete the full shift unless approved by the employer.',
        },
      ],
    },
    {
      'title': 'PAYMENTS & EARNINGS',
      'items': [
        {
          'question': 'When do I get paid?',
          'answer': 'Payments are processed within 24-48 hours after job completion.',
        },
        {
          'question': 'How is my payment calculated?',
          'answer': 'Payment is based on hourly rate and total hours worked.',
        },
        {
          'question': 'How do I withdraw money?',
          'answer': 'Go to Wallet and select your preferred withdrawal method.',
        },
        {
          'question': 'Are there any fees?',
          'answer': 'A small service fee is deducted from each payment.',
        },
      ],
    },
    {
      'title': 'CANCELLATIONS & PENALTIES',
      'items': [
        {
          'question': 'Can I cancel a job after accepting?',
          'answer': 'Cancellations within 24 hours may result in penalties.',
        },
        {
          'question': 'What are the penalty rules?',
          'answer': 'Multiple cancellations can affect your account standing.',
        },
        {
          'question': 'What if I have an emergency?',
          'answer': 'Contact support immediately to explain the situation.',
        },
      ],
    },
    {
      'title': 'RATINGS & REVIEWS',
      'items': [
        {
          'question': 'How does the rating system work?',
          'answer': 'Employers rate you after each job on a 5-star scale.',
        },
        {
          'question': 'Can I see my reviews?',
          'answer': 'Yes, all reviews are visible in your profile.',
        },
        {
          'question': 'What if I receive an unfair rating?',
          'answer': 'You can dispute ratings through the support team.',
        },
      ],
    },
    {
      'title': 'ACCOUNT & SECURITY',
      'items': [
        {
          'question': 'How do I change my password?',
          'answer': 'Go to Settings > Security > Change Password.',
        },
        {
          'question': 'How do I update my job preferences?',
          'answer': 'Go to Profile > Job Preferences to update your settings.',
        },
        {
          'question': 'Is my personal information safe?',
          'answer': 'Yes, we use industry-standard encryption to protect your data.',
        },
        {
          'question': 'Can I delete my account?',
          'answer': 'Yes, contact support to request account deletion.',
        },
      ],
    },
  ];

  void toggleItem(String key) {
    if (expandedItems.contains(key)) {
      expandedItems.remove(key);
    } else {
      expandedItems.add(key);
    }
  }

  bool isExpanded(String key) {
    return expandedItems.contains(key);
  }

  void onBack() {
    Get.back();
  }
}
