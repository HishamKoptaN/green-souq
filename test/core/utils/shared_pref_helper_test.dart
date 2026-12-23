import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/utils/database/shared_pref_helper.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('getIntList returns an empty list for any key', () async {
    expect(await SharedPrefHelper.getIntList(key: 'favorites'), isEmpty);
  });
}
