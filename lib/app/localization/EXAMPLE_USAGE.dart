/// Example usage of the localization system
/// This file demonstrates how to use translations throughout the app

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'translation_keys.dart';
import 'locale_service.dart';

// ============================================================================
// EXAMPLE 1: Simple Text Translation
// ============================================================================

class SimpleTranslationExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(TranslationKeys.home.tr),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(TranslationKeys.welcome.tr),
            SizedBox(height: 16),
            Text(TranslationKeys.findYourDreamJob.tr),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// EXAMPLE 2: Language Selection Controller
// ============================================================================

class LanguageSelectionController extends GetxController {
  final LocaleService localeService = Get.find();
  final selectedLocale = Rx<LocaleModel?>(null);

  @override
  void onInit() {
    super.onInit();
    selectedLocale.value = localeService.currentLocaleModel;
  }

  Future<void> changeLanguage(LocaleModel locale) async {
    await localeService.changeLocaleByModel(locale);
    selectedLocale.value = locale;
    Get.forceAppUpdate();
  }

  String get currentLanguage => localeService.currentLocaleModel.nativeName;
}

// ============================================================================
// EXAMPLE 3: Language Selection View
// ============================================================================

class LanguageSelectionView extends GetView<LanguageSelectionController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(TranslationKeys.language.tr),
      ),
      body: ListView.builder(
        itemCount: LocaleService.supportedLocales.length,
        itemBuilder: (context, index) {
          final locale = LocaleService.supportedLocales[index];
          return Obx(() {
            final isSelected = controller.selectedLocale.value == locale;
            return ListTile(
              title: Text(locale.nativeName),
              subtitle: Text(locale.name),
              trailing: isSelected ? Icon(Icons.check) : null,
              onTap: () => controller.changeLanguage(locale),
            );
          });
        },
      ),
    );
  }
}

// ============================================================================
// EXAMPLE 4: Form with Validation Messages
// ============================================================================

class LoginFormExample extends StatefulWidget {
  @override
  State<LoginFormExample> createState() => _LoginFormExampleState();
}

class _LoginFormExampleState extends State<LoginFormExample> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(TranslationKeys.signIn.tr),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: TranslationKeys.email.tr,
                  hintText: TranslationKeys.email.tr,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return TranslationKeys.fieldRequired.tr;
                  }
                  if (!value.contains('@')) {
                    return TranslationKeys.invalidEmail.tr;
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: TranslationKeys.password.tr,
                  hintText: TranslationKeys.password.tr,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return TranslationKeys.fieldRequired.tr;
                  }
                  if (value.length < 8) {
                    return TranslationKeys.passwordTooShort.tr;
                  }
                  return null;
                },
              ),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Get.snackbar(
                      TranslationKeys.success.tr,
                      TranslationKeys.messageSent.tr,
                    );
                  }
                },
                child: Text(TranslationKeys.signIn.tr),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}

// ============================================================================
// EXAMPLE 5: Job Details View with RTL Support
// ============================================================================

class JobDetailsViewExample extends StatelessWidget {
  final LocaleService localeService = Get.find();

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: localeService.textDirection,
      child: Scaffold(
        appBar: AppBar(
          title: Text(TranslationKeys.jobDetails.tr),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  TranslationKeys.jobDescription.tr,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text('Job description content here'),
                SizedBox(height: 24),
                Text(
                  TranslationKeys.requirements.tr,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text('Requirements content here'),
                SizedBox(height: 24),
                Text(
                  TranslationKeys.location.tr,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text('Location content here'),
                SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Get.snackbar(
                        TranslationKeys.success.tr,
                        TranslationKeys.jobApplied.tr,
                      );
                    },
                    child: Text(TranslationKeys.applyNow.tr),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// EXAMPLE 6: Using Translation Helper
// ============================================================================

class TranslationHelperExample extends GetxController {
  void showValidationError(String fieldType) {
    final message = _getValidationMessage(fieldType);
    Get.snackbar(
      TranslationKeys.error.tr,
      message,
      backgroundColor: Colors.red,
    );
  }

  void showSuccessMessage(String type) {
    final message = _getSuccessMessage(type);
    Get.snackbar(
      TranslationKeys.success.tr,
      message,
      backgroundColor: Colors.green,
    );
  }

  String _getValidationMessage(String type) {
    switch (type) {
      case 'email':
        return TranslationKeys.invalidEmail.tr;
      case 'phone':
        return TranslationKeys.invalidPhone.tr;
      case 'password':
        return TranslationKeys.passwordTooShort.tr;
      default:
        return TranslationKeys.fieldRequired.tr;
    }
  }

  String _getSuccessMessage(String type) {
    switch (type) {
      case 'profile':
        return TranslationKeys.profileUpdated.tr;
      case 'job':
        return TranslationKeys.jobApplied.tr;
      case 'message':
        return TranslationKeys.messageSent.tr;
      default:
        return TranslationKeys.success.tr;
    }
  }
}

// ============================================================================
// EXAMPLE 7: Bottom Navigation with Translations
// ============================================================================

class BottomNavigationExample extends StatefulWidget {
  @override
  State<BottomNavigationExample> createState() =>
      _BottomNavigationExampleState();
}

class _BottomNavigationExampleState extends State<BottomNavigationExample> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('Page ${_selectedIndex + 1}'),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: TranslationKeys.home.tr,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: TranslationKeys.search.tr,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.work),
            label: TranslationKeys.myJobs.tr,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.mail),
            label: TranslationKeys.inbox.tr,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: TranslationKeys.profile.tr,
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// EXAMPLE 8: Profile Settings with Language Option
// ============================================================================

class ProfileSettingsExample extends StatelessWidget {
  final LocaleService localeService = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(TranslationKeys.profile.tr),
      ),
      body: ListView(
        children: [
          ListTile(
            title: Text(TranslationKeys.personalInfo.tr),
            trailing: Icon(Icons.arrow_forward),
            onTap: () {},
          ),
          ListTile(
            title: Text(TranslationKeys.changePassword.tr),
            trailing: Icon(Icons.arrow_forward),
            onTap: () {},
          ),
          ListTile(
            title: Text(TranslationKeys.language.tr),
            subtitle: Obx(() {
              return Text(localeService.currentLocaleModel.nativeName);
            }),
            trailing: Icon(Icons.arrow_forward),
            onTap: () => Get.toNamed('/language-selection'),
          ),
          ListTile(
            title: Text(TranslationKeys.notificationSettings.tr),
            trailing: Icon(Icons.arrow_forward),
            onTap: () {},
          ),
          Divider(),
          ListTile(
            title: Text(TranslationKeys.logout.tr),
            trailing: Icon(Icons.logout),
            onTap: () {
              Get.snackbar(
                TranslationKeys.success.tr,
                'Logged out successfully',
              );
            },
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// EXAMPLE 9: Error Handling with Translations
// ============================================================================

class ErrorHandlingExample extends GetxController {
  void handleNetworkError() {
    Get.snackbar(
      TranslationKeys.error.tr,
      TranslationKeys.noInternetConnection.tr,
      backgroundColor: Colors.red,
    );
  }

  void handleServerError() {
    Get.snackbar(
      TranslationKeys.error.tr,
      TranslationKeys.serverError.tr,
      backgroundColor: Colors.red,
    );
  }

  void handleNotFound() {
    Get.snackbar(
      TranslationKeys.error.tr,
      TranslationKeys.notFound.tr,
      backgroundColor: Colors.red,
    );
  }

  void handleUnauthorized() {
    Get.snackbar(
      TranslationKeys.error.tr,
      TranslationKeys.unauthorized.tr,
      backgroundColor: Colors.red,
    );
  }
}

// ============================================================================
// EXAMPLE 10: Job Status Display with Translations
// ============================================================================

class JobStatusExample extends StatelessWidget {
  final String status; // 'pending', 'approved', 'rejected', etc.

  const JobStatusExample({required this.status});

  String _getStatusTranslation() {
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

  Color _getStatusColor() {
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'approved':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      case 'in_progress':
        return Colors.blue;
      case 'completed':
        return Colors.green;
      case 'cancelled':
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _getStatusColor().withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _getStatusColor()),
      ),
      child: Text(
        _getStatusTranslation(),
        style: TextStyle(
          color: _getStatusColor(),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
