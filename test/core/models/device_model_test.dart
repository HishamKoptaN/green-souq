import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/models/device_model.dart';

void main() {
  const device = DeviceModel(
    model: 'Windows',
    os: 'Windows 11',
    deviceId: 'abc',
    fcmToken: 'token',
  );

  test('fromJson maps the snake case keys', () {
    final parsed = DeviceModel.fromJson({
      'model': 'Pixel',
      'os': 'Android 15',
      'device_id': 'dev-1',
      'fcm_token': 'fcm-1',
    });

    expect(parsed.model, 'Pixel');
    expect(parsed.os, 'Android 15');
    expect(parsed.deviceId, 'dev-1');
    expect(parsed.fcmToken, 'fcm-1');
  });

  test('toJson uses the snake case keys', () {
    final json = device.toJson();

    expect(json['device_id'], 'abc');
    expect(json['fcm_token'], 'token');
    expect(json.containsKey('deviceId'), isFalse);
  });

  test('supports equality and copyWith', () {
    expect(device, equals(device.copyWith()));
    expect(device.copyWith(deviceId: 'other').deviceId, 'other');
    expect(device.copyWith(deviceId: 'other'), isNot(equals(device)));
  });
}
