import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/utils/services/device_service.dart';

void main() {
  test('reports a known platform name', () {
    expect(
      DeviceService.getPlatformInfo(),
      isIn(['Windows', 'macOS', 'Linux', 'Android', 'iOS', 'Web', 'Unknown']),
    );
  });

  test('desktop platform detection is consistent with the platform name', () {
    final platform = DeviceService.getPlatformInfo();
    expect(
      DeviceService.isDesktopPlatform(),
      platform == 'Windows' || platform == 'macOS' || platform == 'Linux',
    );
  });

  test('mobile platform is false on a desktop test runner', () {
    expect(DeviceService.isMobilePlatform(), isFalse);
  });

  test('web platform is false in the VM test runner', () {
    expect(DeviceService.isWebPlatform(), isFalse);
  });
}
