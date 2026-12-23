import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/utils/app_logger.dart';

void main() {
  setUp(() {
    AppLogger.initialize();
  });

  test('logger methods are safe without crashlytics', () {
    expect(() => AppLogger.info('info', tag: 'T'), returnsNormally);
    expect(() => AppLogger.warning('warn', tag: 'T'), returnsNormally);
    expect(
      () => AppLogger.error(
        'err',
        tag: 'T',
        error: StateError('x'),
        stackTrace: StackTrace.current,
      ),
      returnsNormally,
    );
    expect(() => AppLogger.event('evt', parameters: {'a': 1}), returnsNormally);
    expect(() => AppLogger.setUserContext('u1', email: 'e@x', role: 'r'),
        returnsNormally);
    expect(() => AppLogger.setScreenContext('home'), returnsNormally);
    expect(() => AppLogger.clearUserContext(), returnsNormally);
  });

  test('debug output includes level, tag and message', () {
    final lines = <String>[];
    final original = debugPrint;
    debugPrint = (String? message, {int? wrapWidth}) {
      lines.add(message ?? '');
    };
    addTearDown(() {
      debugPrint = original;
    });

    AppLogger.debug('hello', tag: 'X');

    expect(lines.single, contains('[DEBUG]'));
    expect(lines.single, contains('[X] hello'));
  });
}
