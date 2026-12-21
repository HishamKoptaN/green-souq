import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/widgets/forms/phone_number.dart';

void main() {
  test('completeNumber concatenates country code and number', () {
    const phone = PhoneNumber(
      countryCode: '+20',
      number: '1001234567',
      countryISOCode: 'EG',
    );

    expect(phone.completeNumber, '+201001234567');
  });

  test('isValidNumber enforces the 9-12 digits range', () {
    PhoneNumber phone(String number) =>
        PhoneNumber(countryCode: '+20', number: number, countryISOCode: 'EG');

    expect(phone('12345678').isValidNumber(), isFalse);
    expect(phone('123456789').isValidNumber(), isTrue);
    expect(phone('123456789012').isValidNumber(), isTrue);
    expect(phone('1234567890123').isValidNumber(), isFalse);
  });

  test('toString includes all fields', () {
    const phone = PhoneNumber(
      countryCode: '+966',
      number: '555123456',
      countryISOCode: 'SA',
    );

    final text = phone.toString();
    expect(text, contains('+966'));
    expect(text, contains('555123456'));
    expect(text, contains('SA'));
  });

  test('phoneCountries has unique iso and dial codes', () {
    final isoCodes = phoneCountries.map((c) => c.isoCode).toList();
    final dialCodes = phoneCountries.map((c) => c.dialCode).toList();

    expect(isoCodes.toSet().length, isoCodes.length);
    expect(dialCodes.toSet().length, dialCodes.length);
    expect(isoCodes, contains('EG'));
  });

  test('defaultPhoneCountry points to Egypt', () {
    expect(defaultPhoneCountry.isoCode, 'EG');
    expect(defaultPhoneCountry.dialCode, '+20');
  });
}
