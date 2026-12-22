import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/feature_flags/feature_flags_service.dart';

void main() {
  final service = FeatureFlagsService.instance;

  tearDown(() {
    service.flagsNotifier.value = <String, bool>{};
  });

  test('isEnabled is fail-open for unknown keys', () {
    expect(service.isEnabled('unknown_key'), isTrue);
  });

  test('isEnabled is true for explicitly enabled flags', () {
    service.flagsNotifier.value = <String, bool>{'products': true};
    expect(service.isEnabled('products'), isTrue);
  });

  test('isEnabled is false only for explicitly disabled flags', () {
    service.flagsNotifier.value = <String, bool>{'products': false};
    expect(service.isEnabled('products'), isFalse);
    expect(service.isEnabled('jobs'), isTrue);
  });

  test('flagsNotifier notifies listeners on updates', () {
    var notified = 0;
    void listener() => notified++;
    service.flagsNotifier.addListener(listener);
    addTearDown(() => service.flagsNotifier.removeListener(listener));

    service.flagsNotifier.value = <String, bool>{'jobs': false};
    expect(notified, 1);
  });
}
