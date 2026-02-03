# App Localization System

This folder contains the complete localization/internationalization (i18n) system for the app using GetX.

## 📁 Folder Structure

```
lib/app/localization/
├── languages/
│   ├── en_us.dart          # English translations
│   ├── bn_bd.dart          # Bengali translations
│   └── ar_sa.dart          # Arabic translations
├── app_translations.dart    # Main translations class
├── translation_keys.dart    # Translation key constants
├── locale_service.dart      # Locale management service
└── README.md               # This file
```

## 🚀 Setup

### 1. Add GetStorage dependency (if not already added)

```yaml
# pubspec.yaml
dependencies:
  get_storage: ^2.1.1
```

### 2. Initialize in main.dart

```dart
import 'package:get_storage/get_storage.dart';
import 'app/localization/app_translations.dart';
import 'app/localization/locale_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize GetStorage
  await GetStorage.init();
  
  // Initialize LocaleService
  await Get.putAsync(() async => LocaleService());
  
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Job App',
      
      // Localization setup
      translations: AppTranslations(),
      locale: LocaleService.fallbackLocale,
      fallbackLocale: LocaleService.fallbackLocale,
      supportedLocales: LocaleService.supportedLocales
          .map((l) => l.locale)
          .toList(),
      
      home: HomeScreen(),
    );
  }
}
```

## 📝 Usage

### Using Translation Keys

```dart
import 'package:get/get.dart';
import 'app/localization/translation_keys.dart';

// In your widgets
Text(TranslationKeys.welcome.tr)
Text(TranslationKeys.signIn.tr)
Text(TranslationKeys.jobDetails.tr)

// With parameters
Text('hello_user'.trParams({'name': 'John'}))

// Plural
Text('items_count'.trPlural('item', 5))
```

### Changing Language

```dart
import 'package:get/get.dart';
import 'app/localization/locale_service.dart';

class LanguageController extends GetxController {
  final LocaleService _localeService = Get.find();

  // Change to Bengali
  void changeToBengali() {
    _localeService.changeLocale('bn', 'BD');
  }

  // Change to Arabic
  void changeToArabic() {
    _localeService.changeLocale('ar', 'SA');
  }

  // Change to English
  void changeToEnglish() {
    _localeService.changeLocale('en', 'US');
  }

  // Get current locale
  String get currentLanguage {
    return _localeService.currentLocaleModel.nativeName;
  }
}
```

### Language Selection UI

```dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/localization/locale_service.dart';
import 'app/localization/translation_keys.dart';

class LanguageSelectionView extends StatelessWidget {
  final LocaleService _localeService = Get.find();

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
          final isSelected = _localeService.currentLocaleModel == locale;

          return ListTile(
            title: Text(locale.nativeName),
            subtitle: Text(locale.name),
            trailing: isSelected
                ? Icon(Icons.check, color: Colors.green)
                : null,
            onTap: () {
              _localeService.changeLocaleByModel(locale);
              Get.back();
            },
          );
        },
      ),
    );
  }
}
```

## 🌍 Supported Languages

| Language | Code | Native Name |
|----------|------|-------------|
| English  | en_US | English |
| Russian  | ru_RU | Русский |
| Arabic   | ar_SA | العربية |
| Hebrew   | he_IL | עברית |

## ➕ Adding New Language

### 1. Create translation file

Create a new file in `languages/` folder (e.g., `es_es.dart` for Spanish):

```dart
/// Spanish (Spain) translations
const Map<String, String> esES = {
  'app_name': 'Aplicación de Trabajo',
  'welcome': 'Bienvenido',
  'continue': 'Continuar',
  // ... add all translations
};
```

### 2. Add to app_translations.dart

```dart
import 'languages/es_es.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': enUS,
        'bn_BD': bnBD,
        'ar_SA': arSA,
        'es_ES': esES, // Add new language
      };
}
```

### 3. Add to locale_service.dart

```dart
static const List<LocaleModel> supportedLocales = [
  LocaleModel(
    languageCode: 'en',
    countryCode: 'US',
    name: 'English',
    nativeName: 'English',
  ),
  LocaleModel(
    languageCode: 'bn',
    countryCode: 'BD',
    name: 'Bengali',
    nativeName: 'বাংলা',
  ),
  LocaleModel(
    languageCode: 'ar',
    countryCode: 'SA',
    name: 'Arabic',
    nativeName: 'العربية',
  ),
  LocaleModel(
    languageCode: 'es',
    countryCode: 'ES',
    name: 'Spanish',
    nativeName: 'Español',
  ),
];
```

## 🔑 Adding New Translation Keys

### 1. Add key to translation_keys.dart

```dart
class TranslationKeys {
  // ... existing keys
  static const String myNewKey = 'my_new_key';
}
```

### 2. Add translations to all language files

```dart
// en_us.dart
'my_new_key': 'My New Text',

// bn_bd.dart
'my_new_key': 'আমার নতুন টেক্সট',

// ar_sa.dart
'my_new_key': 'النص الجديد الخاص بي',
```

### 3. Use in your code

```dart
Text(TranslationKeys.myNewKey.tr)
```

## 🎨 RTL Support

The system automatically handles RTL (Right-to-Left) languages like Arabic:

```dart
final LocaleService localeService = Get.find();

// Check if current language is RTL
bool isRTL = localeService.isRTL(localeService.currentLocale);

// Get text direction
TextDirection direction = localeService.textDirection;

// Use in widgets
Directionality(
  textDirection: direction,
  child: YourWidget(),
)
```

## 🔄 Auto-Translation Tools

For automatic translation, you can use:

1. **Google Translate API** - Paid service with high accuracy
2. **DeepL API** - High-quality translations
3. **LibreTranslate** - Free and open-source
4. **ChatGPT/Claude** - AI-powered translations

### Example script for auto-translation:

```dart
// tools/translate.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

Future<String> translateText(String text, String targetLang) async {
  // Use your preferred translation API
  final response = await http.post(
    Uri.parse('https://translation-api.com/translate'),
    body: json.encode({
      'text': text,
      'target': targetLang,
    }),
  );
  
  return json.decode(response.body)['translatedText'];
}
```

## 📱 Best Practices

1. **Always use translation keys** - Never hardcode strings in UI
2. **Keep keys organized** - Group related keys together
3. **Use descriptive key names** - Make keys self-explanatory
4. **Test all languages** - Verify translations in all supported languages
5. **Handle text overflow** - Some languages need more space
6. **Consider RTL layouts** - Test with Arabic to ensure proper RTL support
7. **Update all languages** - When adding new keys, update all language files

## 🐛 Troubleshooting

### Translation not showing

- Check if key exists in all language files
- Verify GetStorage is initialized
- Ensure AppTranslations is added to GetMaterialApp

### Language not persisting

- Verify GetStorage.init() is called before runApp()
- Check if LocaleService is properly initialized

### RTL not working

- Ensure Directionality widget is used
- Check if locale is properly set in GetMaterialApp

## 📚 Resources

- [GetX Internationalization](https://github.com/jonataslaw/getx#internationalization)
- [Flutter Internationalization](https://docs.flutter.dev/development/accessibility-and-localization/internationalization)
- [Material Design - Bidirectionality](https://material.io/design/usability/bidirectionality.html)
