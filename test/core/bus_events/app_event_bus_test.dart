import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/bus_events/app_event_bus.dart';
import 'package:green/core/bus_events/global_events.dart';

void main() {
  test('fire emits events that on<T> can receive', () async {
  final received = <RatingUpdatedEvent>[];
  final subscription = AppEventBus.on<RatingUpdatedEvent>().listen(
  (event) => received.add(event),
  );

  AppEventBus.fire(RatingUpdatedEvent(
  rateableId: 42,
  rateableType: 'product',
  newRating: 5,
  ));
  AppEventBus.fire('not a rating event');

  await Future.delayed(const Duration(milliseconds: 50));

  expect(received.length, 1);
  expect(received.first.rateableId, 42);
  expect(received.first.rateableType, 'product');
  expect(received.first.newRating, 5);

  await subscription.cancel();
  });

  test('RatingUpdatedEvent stores all constructor fields', () {
  final event = RatingUpdatedEvent(
  rateableId: 7,
  rateableType: 'shop',
  newRating: 3,
  );

  expect(event.rateableId, 7);
  expect(event.rateableType, 'shop');
  expect(event.newRating, 3);
  });
}
