import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/utils/make_phone_call.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('makePhoneCall is safe when no launcher is available', () async {
    await expectLater(makePhoneCall('0100 000 0000'), completes);
  });

  test('openWhatsApp is safe when no launcher is available', () async {
    await expectLater(openWhatsApp('0100 000 0000'), completes);
  });

  test('openGoogleMaps is safe when no launcher is available', () async {
    await expectLater(openGoogleMaps('30.0444', '31.2357'), completes);
  });
}
