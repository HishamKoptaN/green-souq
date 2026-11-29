import 'dart:io';

import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/storage/data/factories/storage_strategy_factory.dart';
import 'package:green/features/storage/domain/repo_impl/storage_repo_impl.dart';
import 'package:green/features/storage/data/strategies/upload_strategy.dart';
import 'package:green/features/storage/domain/entities/upload_req_entity.dart';
import 'package:mocktail/mocktail.dart';

class _MockFactory extends Mock implements StorageStrategyFactory {}

class _MockStrategy extends Mock implements UploadStrategy {}

void main() {
  late _MockFactory factory;
  late _MockStrategy strategy;
  late UploadReqEntity request;

  setUp(() {
    factory = _MockFactory();
    strategy = _MockStrategy();
    request = UploadReqEntity(disk: 'public', file: File('photo.jpg'));
    registerFallbackValue(request);
    registerFallbackValue(StorageType.public);
    when(
      () => factory.getStrategy(type: any(named: 'type')),
    ).thenReturn(strategy);
    when(() => strategy.upload(uploadReq: any(named: 'uploadReq'))).thenAnswer(
      (_) async => const ExecuteGuard.success(data: null),
    );
  });

  test('upload delegates to the strategy resolved from disk', () async {
    final result = await StorageRepoImpl(factory).upload(uploadReq: request);

    expect(result.toString(), contains('success'));
    verify(() => factory.getStrategy(type: StorageType.public)).called(1);
    verify(() => strategy.upload(uploadReq: request)).called(1);
  });
}
