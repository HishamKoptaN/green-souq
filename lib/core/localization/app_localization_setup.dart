import 'package:material_ui/material_ui.dart';

abstract class AppLocalizationSetup {
  static const List<Locale> supportedLocales = [
    Locale('ar'),
    Locale('en'),
  ];

  /// واجهات التطبيق مبنية على حزمة material_ui (فورك لـ Material)، لذا يجب
  /// استخدام الـ delegates الخاصة بها نفسها؛ استخدام delegates من
  /// flutter_localizations الأصلي يعطي أنواع MaterialLocalizations غير متوافقة
  /// ويسبب «No MaterialLocalizations found» مع اللغة العربية.
  static List<LocalizationsDelegate<dynamic>> localizationDelegates = [
    ...GlobalMaterialLocalizations.delegates,
  ];

  static LocaleResolutionCallback localeResolutionCallback =
      (locale, supportedLocales) {
        if (locale != null) {
          for (final supportedLocale in supportedLocales) {
            if (supportedLocale.languageCode == locale.languageCode) {
              return supportedLocale;
            }
          }
        }
        return const Locale('en');
      };
}
