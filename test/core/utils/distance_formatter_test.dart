import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/utils/extensions/distance_formatter.dart';

void main() {
  test('returns empty for null or empty input', () {
    String? value;
    expect(value.toFormattedDistance(), '');
    expect(''.toFormattedDistance(), '');
  });

  test('returns empty for zero or unparsable input', () {
    expect('0'.toFormattedDistance(), '');
    expect('abc'.toFormattedDistance(), '');
  });

  test('formats distances below a kilometer as meters', () {
    expect('0.5'.toFormattedDistance(), '500 متر');
    expect('0.123'.toFormattedDistance(), '123 متر');
  });

  test('formats kilometer distances with one decimal', () {
    expect('2.34'.toFormattedDistance(), '2.3 كم');
    expect('1'.toFormattedDistance(), '1.0 كم');
  });
}
