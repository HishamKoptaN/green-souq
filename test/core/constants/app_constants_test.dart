import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/constants/api_constants.dart';
import 'package:green/core/constants/storage_keys.dart';

void main() {
  group('StorageKeys', () {
    test('allKeys contains the core persisted keys', () {
      expect(StorageKeys.allKeys, contains(StorageKeys.authToken));
      expect(StorageKeys.allKeys, contains(StorageKeys.refreshToken));
      expect(StorageKeys.allKeys, contains(StorageKeys.userId));
      expect(StorageKeys.allKeys, contains(StorageKeys.userEmail));
    });

    test('allKeys has no duplicates', () {
      expect(StorageKeys.allKeys.toSet().length, StorageKeys.allKeys.length);
    });

    test('individual keys are unique values', () {
      final keys = [
        StorageKeys.authToken,
        StorageKeys.refreshToken,
        StorageKeys.isFirstLaunch,
        StorageKeys.userId,
        StorageKeys.userEmail,
        StorageKeys.userName,
        StorageKeys.userPhone,
        StorageKeys.userRole,
        StorageKeys.userProfileImage,
        StorageKeys.themeMode,
        StorageKeys.languageCode,
        StorageKeys.countryCode,
        StorageKeys.apiLastSync,
        StorageKeys.selectedBranchId,
        StorageKeys.selectedBranchName,
        StorageKeys.fcmToken,
        StorageKeys.notificationsEnabled,
        StorageKeys.lastNotificationCheck,
        StorageKeys.cartItems,
        StorageKeys.lastOrderId,
        StorageKeys.pendingOrdersCount,
      ];
      expect(keys.toSet().length, keys.length);
    });
  });

  group('ApiConstants', () {
    test('exposes non-empty endpoint paths', () {
      expect(ApiConstants.login, isNotEmpty);
      expect(ApiConstants.signup, isNotEmpty);
      expect(ApiConstants.logout, isNotEmpty);
      expect(ApiConstants.profile, isNotEmpty);
      expect(ApiConstants.posts, isNotEmpty);
      expect(ApiConstants.jobs, isNotEmpty);
      expect(ApiConstants.orders, isNotEmpty);
      expect(ApiConstants.notifications, isNotEmpty);
    });

    test('exposes header and timeout defaults', () {
      expect(ApiConstants.contentType, 'Content-Type');
      expect(ApiConstants.applicationJson, 'application/json');
      expect(ApiConstants.authorization, 'Authorization');
      expect(ApiConstants.acceptLanguage, 'Accept-Language');
      expect(ApiConstants.receiveTimeout, greaterThan(0));
      expect(ApiConstants.connectTimeout, greaterThan(0));
      expect(ApiConstants.sendTimeout, greaterThan(0));
    });

    test('exposes absolute urls for app download and latest release', () {
      expect(
        Uri.parse(ApiConstants.appDownloadUrl).hasScheme,
        isTrue,
      );
      expect(
        Uri.parse(ApiConstants.appLatestUrl).hasScheme,
        isTrue,
      );
    });
  });
}
