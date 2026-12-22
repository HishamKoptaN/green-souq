import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/localization/app_localization_setup.dart';

void main() {
  final resolve = AppLocalizationSetup.localeResolutionCallback;
  const supported = AppLocalizationSetup.supportedLocales;

  test('keeps Arabic for an Arabic device locale', () {
    expect(resolve(const Locale('ar', 'EG'), supported), const Locale('ar'));
  });

  test('matches by language code regardless of country', () {
    expect(resolve(const Locale('en', 'US'), supported), const Locale('en'));
    expect(resolve(const Locale('ar', 'SA'), supported), const Locale('ar'));
  });

  test('falls back to English for unsupported languages', () {
    expect(resolve(const Locale('fr'), supported), const Locale('en'));
  });

  test('falls back to English when the locale is unknown', () {
    expect(resolve(null, supported), const Locale('en'));
  });
}
