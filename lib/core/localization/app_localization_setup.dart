import 'package:material_ui/material_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'custom_localization_delegates.dart';

abstract class AppLocalizationSetup {
  static const List<Locale> supportedLocales = [
    Locale('ar'),
    Locale('en'),
  ];

  static List<LocalizationsDelegate<dynamic>> localizationDelegates = [
    CustomMaterialLocalizationsDelegate(),
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    DefaultMaterialLocalizations.delegate,
    DefaultWidgetsLocalizations.delegate,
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
