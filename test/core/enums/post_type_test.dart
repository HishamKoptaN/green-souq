import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/enums/post_type.dart';

void main() {
  test('returns null for a null type', () {
    expect(getPostType(type: null), isNull);
  });

  test('parses a known type by name', () {
    expect(getPostType(type: 'social'), PostType.social);
  });

  test('returns null for an unknown type', () {
    expect(getPostType(type: 'unknown'), isNull);
    expect(getPostType(type: ''), isNull);
  });
}
