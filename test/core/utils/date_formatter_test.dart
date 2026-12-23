import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:green/core/utils/date_formatter.dart';
import 'package:green/core/utils/extensions/date_time_extensions.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('ar');
  });

  test('formatDate returns empty for null', () {
    expect(formatDate(dateTime: null), '');
  });

  test('formatDate formats a DateTime far from now as numeric date', () {
    expect(formatDate(dateTime: DateTime(2020, 1, 2)), '2/1/2020');
  });

  test('formatDate returns the raw string for unparsable input', () {
    expect(formatDate(dateTime: 'not-a-date'), 'not-a-date');
  });

  test('formatDate falls back to toString for unsupported types', () {
    expect(formatDate(dateTime: 42), '42');
  });

  test('toLocalDateTime parses and rejects values', () {
    expect(''.toLocalDateTime(), isNull);
    expect('invalid'.toLocalDateTime(), isNull);
    expect('2026-01-02T10:30:00'.toLocalDateTime(), isNotNull);
    expect('2026-01-02 10:30:00'.toLocalDateTime(), isNotNull);
  });

  test('toTimeAgo returns the input when it cannot be parsed', () {
    expect('invalid'.toTimeAgo(), 'invalid');
  });

  test('toTimeAgo formats a recent date', () {
    final recent = DateTime.now()
        .subtract(const Duration(minutes: 5))
        .toIso8601String();
    expect(recent.toTimeAgo(), isNot(recent));
  });

  test('toSmartDate falls back to the input for invalid values', () {
    expect('invalid'.toSmartDate(), 'invalid');
  });

  test('toSmartDate shows the full year for old dates', () {
    expect('2020-01-02 10:00:00'.toSmartDate(), contains('2020'));
  });
}
