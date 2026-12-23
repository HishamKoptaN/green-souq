import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/utils/coordinate_parser.dart';
import 'package:latlong2/latlong.dart';

void main() {
  test('parses comma separated coordinates', () {
    final result = CoordinateParser.parse('30.0444, 31.2357');
    expect(result, const LatLng(30.0444, 31.2357));
  });

  test('parses space separated and negative coordinates', () {
    expect(
      CoordinateParser.parse('-33.8688 151.2093'),
      const LatLng(-33.8688, 151.2093),
    );
    expect(
      CoordinateParser.parse('  30.0444   31.2357  '),
      const LatLng(30.0444, 31.2357),
    );
  });

  test('rejects out of range values', () {
    expect(CoordinateParser.parse('91, 31'), isNull);
    expect(CoordinateParser.parse('30, 181'), isNull);
  });

  test('rejects malformed input', () {
    expect(CoordinateParser.parse('abc'), isNull);
    expect(CoordinateParser.parse('30'), isNull);
    expect(CoordinateParser.parse(''), isNull);
  });

  test('isValid mirrors parse', () {
    expect(CoordinateParser.isValid('30, 31'), isTrue);
    expect(CoordinateParser.isValid('x'), isFalse);
  });
}
