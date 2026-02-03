import 'package:get/get.dart';
import 'languages/en_us.dart';
import 'languages/ru_ru.dart';
import 'languages/ar_sa.dart';
import 'languages/he_il.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': enUS,
        'ru_RU': ruRU,
        'ar_SA': arSA,
        'he_IL': heIL,
      };
}
