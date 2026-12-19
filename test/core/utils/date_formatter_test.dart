import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/utils/date_formatter.dart';

void main() {
  test('formatDate returns empty for null', () {
    expect(formatDate(dateTime: null), '');
  });

  test('formatDate returns the input for unparseable strings', () {
    expect(formatDate(dateTime: 'not-a-date'), 'not-a-date');
  });

  test('formatDate parses full ISO-like dates', () {
    final result = formatDate(dateTime: '2026-01-15');
    expect(result, isNotEmpty);
  });

  test('formatDate accepts DateTime input', () {
    final result = formatDate(dateTime: DateTime(2026, 1, 15));
    expect(result, isNotEmpty);
  });
}
