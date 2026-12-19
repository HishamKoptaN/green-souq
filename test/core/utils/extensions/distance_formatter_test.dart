import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/utils/extensions/distance_formatter.dart';

void main() {
  test('formats null and empty distances as empty', () {
    expect(null.toFormattedDistance(), '');
    expect(''.toFormattedDistance(), '');
  });

  test('formats zero as empty', () {
    expect('0'.toFormattedDistance(), '');
    expect('0.0'.toFormattedDistance(), '');
  });

  test('formats sub-kilometer distances in meters', () {
    expect('0.5'.toFormattedDistance(), contains('500'));
  });

  test('formats kilometer distances with one decimal', () {
    expect('2.5'.toFormattedDistance(), '2.5 كم');
  });

  test('falls back to empty for unparseable input', () {
    expect('abc'.toFormattedDistance(), '');
  });
}
