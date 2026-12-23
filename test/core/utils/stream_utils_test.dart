import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/utils/stream_utils.dart';

void main() {
  test('emits only the latest value after the throttle window', () {
    fakeAsync((async) {
      final controller = ThrottledStreamController<int>(
        throttleDuration: const Duration(milliseconds: 100),
      );
      final received = <int>[];
      controller.stream.listen(received.add);

      controller.add(1);
      controller.add(2);
      async.elapse(const Duration(milliseconds: 50));
      controller.add(3);
      async.elapse(const Duration(milliseconds: 101));

      expect(received, [3]);
      controller.close();
      async.flushMicrotasks();
    });
  });

  test('emits once per quiet window', () {
    fakeAsync((async) {
      final controller = ThrottledStreamController<int>(
        throttleDuration: const Duration(milliseconds: 100),
      );
      final received = <int>[];
      controller.stream.listen(received.add);

      controller.add(1);
      async.elapse(const Duration(milliseconds: 101));
      controller.add(2);
      async.elapse(const Duration(milliseconds: 101));

      expect(received, [1, 2]);
      controller.close();
      async.flushMicrotasks();
    });
  });

  test('createThrottledStream forwards values and errors', () {
    fakeAsync((async) {
      final source = StreamController<int>();
      final throttled = createThrottledStream<int>(
        source.stream,
        throttleDuration: const Duration(milliseconds: 100),
      );
      final received = <int>[];
      Object? error;
      throttled.listen(received.add, onError: (Object e) => error = e);

      source.add(1);
      source.add(2);
      async.elapse(const Duration(milliseconds: 101));
      source.addError(StateError('boom'));
      async.elapse(const Duration(milliseconds: 1));

      expect(received, [2]);
      expect(error, isA<StateError>());
      source.close();
      async.flushMicrotasks();
    });
  });
}
