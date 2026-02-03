# Integration Guide

This guide shows how to integrate the localization system into your existing Job App.

## Step 1: Update main.dart

```dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'app/localization/app_translations.dart';
import 'app/localization/locale_service.dart';
import 'app/routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize GetStorage for locale persistence
  await GetStorage.init();
  
  // Initialize LocaleService
  await Get.putAsync(() async => LocaleService());
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final localeService = Get.find<LocaleService>();
    
    return GetMaterialApp(
      title: 'Job App',
      debugShowCheckedModeBanner: false,
      
      // Localization Configuration
      translations: AppTranslations(),
      locale: localeService.currentLocale,
      fallbackLocale: LocaleService.fallbackLocale,
      
      // Routes
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      
      // Theme
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
    );
  }
}
```

## Step 2: Update Language View (Business Owner)

Update `lib/app/modules/business_owner/language/views/language_view.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../localization/locale_service.dart';
import '../../../localization/translation_keys.dart';

class LanguageView extends GetView {
  const LanguageView({super.key});

  @override
  Widget build(BuildContext context) {
    final localeService = Get.find<LocaleService>();
    
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Text(
          TranslationKeys.language.tr,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Obx(() {
        final currentLocale = localeService.currentLocaleModel;
        
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: LocaleService.supportedLocales.length,
          separatorBuilder: (context, index) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final locale = LocaleService.supportedLocales[index];
            final isSelected = currentLocale == locale;
            
            return ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              title: Text(
                locale.nativeName,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected ? Colors.blue : Colors.black87,
                ),
              ),
              subtitle: Text(
                locale.name,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              trailing: isSelected
                  ? const Icon(
                      Icons.check_circle,
                      color: Colors.blue,
                      size: 24,
                    )
                  : const Icon(
                      Icons.circle_outlined,
                      color: Colors.grey,
                      size: 24,
                    ),
              onTap: () async {
                await localeService.changeLocaleByModel(locale);
                Get.forceAppUpdate(); // Force UI update
              },
            );
          },
        );
      }),
    );
  }
}
```

## Step 3: Update Language Controller

Update `lib/app/modules/business_owner/language/controllers/language_controller.dart`:

```dart
import 'package:get/get.dart';
import '../../../localization/locale_service.dart';

class LanguageController extends GetxController {
  final LocaleService localeService = Get.find();
  
  // Observable for current locale
  final Rx<LocaleModel> currentLocale = LocaleService.supportedLocales.first.obs;
  
  @override
  void onInit() {
    super.onInit();
    currentLocale.value = localeService.currentLocaleModel;
  }
  
  Future<void> changeLanguage(LocaleModel locale) async {
    await localeService.changeLocaleByModel(locale);
    currentLocale.value = locale;
    Get.forceAppUpdate();
  }
  
  String get currentLanguageName => currentLocale.value.nativeName;
}
```

## Step 4: Example Usage in Existing Views

### Update Job Seeker Home View

```dart
// lib/app/modules/job_seeker/home/views/job_seeker_home_view.dart

import '../../../localization/translation_keys.dart';

// Replace hardcoded strings with translation keys
Text(TranslationKeys.home.tr)
Text(TranslationKeys.searchJobs.tr)
Text(TranslationKeys.recentJobs.tr)
```

### Update Profile View

```dart
// lib/app/modules/job_seeker/profile/views/job_seeker_profile_view.dart

import '../../../localization/translation_keys.dart';

// Replace hardcoded strings
Text(TranslationKeys.profile.tr)
Text(TranslationKeys.personalInfo.tr)
Text(TranslationKeys.settings.tr)
Text(TranslationKeys.logout.tr)
```

### Update Job Details View

```dart
// lib/app/modules/job_seeker/job_details/views/job_seeker_job_details_view.dart

import '../../../localization/translation_keys.dart';

// Replace hardcoded strings
Text(TranslationKeys.jobDetails.tr)
Text(TranslationKeys.jobDescription.tr)
Text(TranslationKeys.requirements.tr)
Text(TranslationKeys.location.tr)
Text(TranslationKeys.applyNow.tr)
```

## Step 5: Update Bottom Navigation

```dart
// lib/app/modules/job_seeker/home/widgets/bottom_navigation.dart

import '../../../localization/translation_keys.dart';

BottomNavigationBarItem(
  icon: Icon(Icons.home_rounded),
  label: TranslationKeys.home.tr,
),
BottomNavigationBarItem(
  icon: Icon(Icons.search_rounded),
  label: TranslationKeys.search.tr,
),
BottomNavigationBarItem(
  icon: Icon(Icons.work_history_rounded),
  label: TranslationKeys.myJobs.tr,
),
BottomNavigationBarItem(
  icon: Icon(Icons.mail_outline_rounded),
  label: TranslationKeys.inbox.tr,
),
BottomNavigationBarItem(
  icon: Icon(Icons.account_circle_outlined),
  label: TranslationKeys.profile.tr,
),
```

## Step 6: Handle RTL Languages

For views that need RTL support (like Arabic):

```dart
import '../../../localization/locale_service.dart';

class MyView extends GetView {
  @override
  Widget build(BuildContext context) {
    final localeService = Get.find<LocaleService>();
    
    return Directionality(
      textDirection: localeService.textDirection,
      child: Scaffold(
        // Your content
      ),
    );
  }
}
```

## Step 7: Run Flutter Pub Get

```bash
flutter pub get
```

## Step 8: Test

1. Run the app
2. Navigate to Language settings
3. Change language
4. Verify all text updates correctly
5. Test RTL with Arabic

## Migration Checklist

- [ ] Update main.dart with localization setup
- [ ] Update language view and controller
- [ ] Replace hardcoded strings in all views
- [ ] Update bottom navigation labels
- [ ] Add RTL support where needed
- [ ] Test all languages
- [ ] Verify text doesn't overflow in any language
- [ ] Test language persistence (close and reopen app)

## Common Patterns

### Button with translation
```dart
ElevatedButton(
  onPressed: () {},
  child: Text(TranslationKeys.continueText.tr),
)
```

### AppBar with translation
```dart
AppBar(
  title: Text(TranslationKeys.jobDetails.tr),
)
```

### Form field with translation
```dart
TextFormField(
  decoration: InputDecoration(
    labelText: TranslationKeys.email.tr,
    hintText: TranslationKeys.email.tr,
  ),
)
```

### Validation with translation
```dart
validator: (value) {
  if (value == null || value.isEmpty) {
    return TranslationKeys.fieldRequired.tr;
  }
  return null;
}
```

### Snackbar with translation
```dart
Get.snackbar(
  TranslationKeys.success.tr,
  TranslationKeys.profileUpdated.tr,
)
```

## Notes

- Always use `.tr` extension to get translated text
- Use `TranslationKeys` constants instead of string literals
- Test with all supported languages before release
- Consider text length differences between languages
- Arabic requires RTL layout support
