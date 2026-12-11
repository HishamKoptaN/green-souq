import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/localization/app_localization_setup.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('app supports only Arabic and English', () {
    expect(
      AppLocalizationSetup.supportedLocales.map((l) => l.languageCode).toList(),
      ['ar', 'en'],
    );
  });

  test('material delegate comes from material_ui and supports Arabic', () {
    expect(
      AppLocalizationSetup.localizationDelegates,
      contains(GlobalMaterialLocalizations.delegate),
    );
    expect(GlobalMaterialLocalizations.delegate.isSupported(const Locale('ar')), isTrue);
    expect(GlobalMaterialLocalizations.delegate.isSupported(const Locale('en')), isTrue);
  });

  test('unknown system locales resolve to English', () {
    final resolved = AppLocalizationSetup.localeResolutionCallback(
      const Locale('fr'),
      AppLocalizationSetup.supportedLocales,
    );
    expect(resolved?.languageCode, 'en');
  });
}
