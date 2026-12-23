import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/utils/app_file_manager.dart';

void main() {
  late Directory tempDir;
  late AppFileManager manager;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('file_manager_test');
    manager = AppFileManager();
  });

  tearDown(() async {
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('fileExists reflects the filesystem', () async {
    final file = File('${tempDir.path}/a.txt')..writeAsStringSync('hello');

    expect(await manager.fileExists(file.path), isTrue);
    expect(await manager.fileExists('${tempDir.path}/missing.txt'), isFalse);
  });

  test('getFileSize returns the length or zero', () async {
    final file = File('${tempDir.path}/a.txt')..writeAsStringSync('hello');

    expect(await manager.getFileSize(file.path), 5);
    expect(await manager.getFileSize('${tempDir.path}/missing.txt'), 0);
  });

  test('deleteTempFile removes the file once', () async {
    final file = File('${tempDir.path}/a.txt')..writeAsStringSync('x');

    expect(await manager.deleteTempFile(file.path), isTrue);
    expect(file.existsSync(), isFalse);
    expect(await manager.deleteTempFile(file.path), isFalse);
  });

  test('copyFileToTempDirectory returns null for a missing source', () async {
    expect(
      await manager.copyFileToTempDirectory('${tempDir.path}/missing.bin'),
      isNull,
    );
  });
}
