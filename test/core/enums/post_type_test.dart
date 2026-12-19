import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/enums/post_type.dart';

void main() {
  test('getPostType returns null for null type', () {
    expect(getPostType(type: null), isNull);
  });

  test('getPostType maps known type names', () {
    expect(getPostType(type: 'social'), PostType.social);
  });

  test('getPostType returns null for unknown type', () {
    expect(getPostType(type: 'unknown'), isNull);
  });
}
