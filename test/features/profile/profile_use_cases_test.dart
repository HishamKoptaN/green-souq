import 'dart:io';

import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/profile/domain/entities/edited_profile_entity.dart';
import 'package:green/features/profile/domain/entities/profile_entity.dart';
import 'package:green/features/profile/domain/repo/profile_repo.dart';
import 'package:green/features/profile/domain/use_cases/profile_use_cases.dart';
import 'package:green/features/storage/data/repo/storage_repo.dart';
import 'package:mocktail/mocktail.dart';

class _MockProfileRepo extends Mock implements ProfileRepo {}

class _MockStorageRepo extends Mock implements StorageRepo {}

void main() {
  late _MockProfileRepo repo;
  late _MockStorageRepo storage;
  const profile = ProfileEntity(id: 1, name: 'مزارع');
  const edited = EditedProfileEntity(bio: 'نبذة');

  setUp(() {
    repo = _MockProfileRepo();
    storage = _MockStorageRepo();
    registerFallbackValue(edited);
    registerFallbackValue(File('avatar.png'));
  });

  test('getProfile delegates to the repository', () async {
    when(() => repo.getProfile())
        .thenAnswer((_) async => const ExecuteGuard.success(data: profile));

    final result = await ProfileUseCases(repo, storage).getProfile();

    result.maybeWhen(
      success: (data) {
        expect(data?.name, 'مزارع');
      },
      orElse: () {
        fail('expected success');
      },
    );
  });

  test('updateProfile without avatar delegates directly', () async {
    when(
      () => repo.updateProfile(
        updateProfileReqEntity: any(named: 'updateProfileReqEntity'),
      ),
    ).thenAnswer((_) async => const ExecuteGuard.success(data: profile));

    await ProfileUseCases(repo, storage).updateProfile(editableProfile: edited);

    verify(() => repo.updateProfile(updateProfileReqEntity: edited)).called(1);
    verifyNever(() => repo.presignedAvatarUrl(file: any(named: 'file')));
  });
}
