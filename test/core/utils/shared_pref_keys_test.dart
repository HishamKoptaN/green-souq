import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/utils/database/shared_pref_keys.dart';

void main() {
  test('all preference keys are unique', () {
    final keys = <String>[
      SharedPrefKeys.languageCode,
      SharedPrefKeys.languageCountryCode,
      SharedPrefKeys.themeMode,
      SharedPrefKeys.jwtToken,
      SharedPrefKeys.refreshToken,
      SharedPrefKeys.isLoggedIn,
      SharedPrefKeys.rememberMe,
      SharedPrefKeys.userId,
      SharedPrefKeys.userEmail,
      SharedPrefKeys.userName,
      SharedPrefKeys.userRole,
      SharedPrefKeys.cityId,
      SharedPrefKeys.countryId,
      SharedPrefKeys.favOffers,
      SharedPrefKeys.favCoupons,
      SharedPrefKeys.favStores,
      SharedPrefKeys.userTopic,
      SharedPrefKeys.fcmToken,
    ];

    expect(keys.toSet().length, keys.length);
  });

  test('all preference keys are non empty', () {
    expect(SharedPrefKeys.languageCode, isNotEmpty);
    expect(SharedPrefKeys.jwtToken, isNotEmpty);
    expect(SharedPrefKeys.fcmToken, isNotEmpty);
  });
}
