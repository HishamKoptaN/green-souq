import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/utils/converters/file_converter.dart';

void main() {
  const converter = FileConverter();

  test('fromJson returns null for null', () {
    expect(converter.fromJson(null), isNull);
  });

  test('fromJson wraps the path in a File', () {
    final file = converter.fromJson('/tmp/a.txt');
    expect(file, isA<File>());
    expect(file!.path, '/tmp/a.txt');
  });

  test('toJson stores only the path', () {
    expect(converter.toJson(File('/x/y.png')), '/x/y.png');
  });

  test('toJson returns null for null', () {
    expect(converter.toJson(null), isNull);
  });

  test('round trips a path', () {
    const path = '/data/file.pdf';
    expect(converter.toJson(converter.fromJson(path)), path);
  });
}
