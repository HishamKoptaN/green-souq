/// نموذج رقم هاتف مستقل عن أي مكتبة خارجية.
class PhoneNumber {
  const PhoneNumber({
    required this.countryCode,
    required this.number,
    required this.countryISOCode,
  });

  /// رمز الدولة بصيغة +20.
  final String countryCode;

  /// الرقم الوطني بأرقام فقط وبدون الصفر البادئ.
  final String number;

  final String countryISOCode;

  String get completeNumber => '$countryCode$number';

  /// تحقق مبدئي من طول الرقم الوطني (أرقام عربية غالباً 9–12 رقماً).
  bool isValidNumber() => number.length >= 9 && number.length <= 12;

  @override
  String toString() =>
      'PhoneNumber(countryCode: $countryCode, number: $number, '
      'countryISOCode: $countryISOCode)';
}

/// دولة مع رمز الاتصال الدولي الخاص بها.
class PhoneCountry {
  const PhoneCountry({
    required this.isoCode,
    required this.dialCode,
    required this.nameAr,
    required this.nameEn,
  });

  final String isoCode;
  final String dialCode;
  final String nameAr;
  final String nameEn;
}

/// الدول الشائعة في واجهة اختيار رمز الدولة.
const List<PhoneCountry> phoneCountries = [
  PhoneCountry(isoCode: 'EG', dialCode: '+20', nameAr: 'مصر', nameEn: 'Egypt'),
  PhoneCountry(
    isoCode: 'SA',
    dialCode: '+966',
    nameAr: 'السعودية',
    nameEn: 'Saudi Arabia',
  ),
  PhoneCountry(
    isoCode: 'AE',
    dialCode: '+971',
    nameAr: 'الإمارات',
    nameEn: 'UAE',
  ),
  PhoneCountry(isoCode: 'QA', dialCode: '+974', nameAr: 'قطر', nameEn: 'Qatar'),
  PhoneCountry(
    isoCode: 'KW',
    dialCode: '+965',
    nameAr: 'الكويت',
    nameEn: 'Kuwait',
  ),
  PhoneCountry(
    isoCode: 'BH',
    dialCode: '+973',
    nameAr: 'البحرين',
    nameEn: 'Bahrain',
  ),
  PhoneCountry(
    isoCode: 'OM',
    dialCode: '+968',
    nameAr: 'عُمان',
    nameEn: 'Oman',
  ),
  PhoneCountry(
    isoCode: 'JO',
    dialCode: '+962',
    nameAr: 'الأردن',
    nameEn: 'Jordan',
  ),
  PhoneCountry(
    isoCode: 'PS',
    dialCode: '+970',
    nameAr: 'فلسطين',
    nameEn: 'Palestine',
  ),
  PhoneCountry(
    isoCode: 'LB',
    dialCode: '+961',
    nameAr: 'لبنان',
    nameEn: 'Lebanon',
  ),
  PhoneCountry(
    isoCode: 'SY',
    dialCode: '+963',
    nameAr: 'سوريا',
    nameEn: 'Syria',
  ),
  PhoneCountry(
    isoCode: 'IQ',
    dialCode: '+964',
    nameAr: 'العراق',
    nameEn: 'Iraq',
  ),
  PhoneCountry(
    isoCode: 'YE',
    dialCode: '+967',
    nameAr: 'اليمن',
    nameEn: 'Yemen',
  ),
  PhoneCountry(
    isoCode: 'SD',
    dialCode: '+249',
    nameAr: 'السودان',
    nameEn: 'Sudan',
  ),
  PhoneCountry(
    isoCode: 'LY',
    dialCode: '+218',
    nameAr: 'ليبيا',
    nameEn: 'Libya',
  ),
  PhoneCountry(
    isoCode: 'TN',
    dialCode: '+216',
    nameAr: 'تونس',
    nameEn: 'Tunisia',
  ),
  PhoneCountry(
    isoCode: 'DZ',
    dialCode: '+213',
    nameAr: 'الجزائر',
    nameEn: 'Algeria',
  ),
  PhoneCountry(
    isoCode: 'MA',
    dialCode: '+212',
    nameAr: 'المغرب',
    nameEn: 'Morocco',
  ),
  PhoneCountry(
    isoCode: 'MR',
    dialCode: '+222',
    nameAr: 'موريتانيا',
    nameEn: 'Mauritania',
  ),
  PhoneCountry(
    isoCode: 'SO',
    dialCode: '+252',
    nameAr: 'الصومال',
    nameEn: 'Somalia',
  ),
  PhoneCountry(
    isoCode: 'ET',
    dialCode: '+251',
    nameAr: 'إثيوبيا',
    nameEn: 'Ethiopia',
  ),
  PhoneCountry(
    isoCode: 'ER',
    dialCode: '+291',
    nameAr: 'إريتريا',
    nameEn: 'Eritrea',
  ),
];

/// الدولة الافتراضية عند عدم وجود قيمة أولية.
const PhoneCountry defaultPhoneCountry = PhoneCountry(
  isoCode: 'EG',
  dialCode: '+20',
  nameAr: 'مصر',
  nameEn: 'Egypt',
);
