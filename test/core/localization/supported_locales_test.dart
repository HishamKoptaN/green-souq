import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/localization/app_localization_setup.dart';
import 'package:green/core/localization/custom_localization_delegates.dart';

void main() {
  test('app supports only Arabic and English', () {
    expect(
      AppLocalizationSetup.supportedLocales.map((l) => l.languageCode).toList(),
      ['ar', 'en'],
    );
  });

  test('material delegate accepts only Arabic and English', () {
    final delegate = CustomMaterialLocalizationsDelegate();
    expect(delegate.isSupported(const Locale('ar')), isTrue);
    expect(delegate.isSupported(const Locale('en')), isTrue);
    expect(delegate.isSupported(const Locale('fr')), isFalse);
    expect(delegate.isSupported(const Locale('sw')), isFalse);
  });

  test('unknown system locales resolve to English', () {
    final resolved = AppLocalizationSetup.localeResolutionCallback(
      const Locale('fr'),
      AppLocalizationSetup.supportedLocales,
    );
    expect(resolved?.languageCode, 'en');
  });
}
