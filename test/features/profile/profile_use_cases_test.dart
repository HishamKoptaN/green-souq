import 'dart:io';

import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/profile/domain/entities/edited_profile_entity.dart';
import 'package:green/features/profile/domain/entities/profile_entity.dart';
import 'package:green/features/profile/domain/repo/profile_repo.dart';
import 'package:green/features/profile/domain/use_cases/profile_use_cases.dart';
import 'package:green/features/storage/data/repo/storage_repo.dart';
import 'package:green/features/storage/domain/entities/upload_req_entity.dart';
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
    registerFallbackValue(
      UploadReqEntity(disk: 'public', file: File('avatar.png')),
    );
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

  test('updateProfile stores the Cloudinary URL returned by the upload', () async {
    const avatarProfile = EditedProfileEntity(avatar: 'avatar.png');
    when(() => repo.presignedAvatarUrl(file: any(named: 'file'))).thenAnswer(
      (_) async => .success(
        data: UploadReqEntity(
          disk: 'cloudinary',
          file: File('avatar.png'),
          filePath: 'avatars',
        ),
      ),
    );
    when(() => storage.upload(uploadReq: any(named: 'uploadReq'))).thenAnswer(
      (_) async => const .success(
        data: 'https://res.cloudinary.com/demo/image/upload/f_auto,q_auto,w_400/avatars/a.png',
      ),
    );
    when(
      () => repo.updateProfile(
        updateProfileReqEntity: any(named: 'updateProfileReqEntity'),
      ),
    ).thenAnswer((_) async => const ExecuteGuard.success(data: profile));

    await ProfileUseCases(repo, storage).updateProfile(
      editableProfile: avatarProfile,
    );

    verify(
      () => repo.updateProfile(
        updateProfileReqEntity: const EditedProfileEntity(
          avatar: 'https://res.cloudinary.com/demo/image/upload/f_auto,q_auto,w_400/avatars/a.png',
        ),
      ),
    ).called(1);
  });

  test('updateProfile with avatar fails when upload fails', () async {
    final avatarProfile = const EditedProfileEntity(avatar: 'avatar.png');
    when(() => repo.presignedAvatarUrl(file: any(named: 'file'))).thenAnswer(
      (_) async => .success(
        data: UploadReqEntity(
          disk: 'public',
          file: File('avatar.png'),
          filePath: 'users/profiles/avatar/1.png',
        ),
      ),
    );
    when(() => storage.upload(uploadReq: any(named: 'uploadReq')))
        .thenAnswer((_) async => const .failure(errorInfo: ErrorInfo(message: 'upload failed')));

    final result = await ProfileUseCases(repo, storage).updateProfile(editableProfile: avatarProfile);

    expect(result, isA<Failure<ProfileEntity>>());
    verifyNever(() => repo.updateProfile(updateProfileReqEntity: any(named: 'updateProfileReqEntity')));
  });
}
