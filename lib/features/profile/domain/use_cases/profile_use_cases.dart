import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:error_handler/error_handler.dart';

import '../../../storage/data/repo/storage_repo.dart';
import '../entities/edited_profile_entity.dart';
import '../entities/profile_entity.dart';
import '../repo/profile_repo.dart';

abstract interface class ProfileUseCasesContract {
  Future<ExecuteGuard<ProfileEntity>> getProfile();
  Future<ExecuteGuard<ProfileEntity>> updateProfile({
    required EditedProfileEntity editableProfile,
  });
}

@lazySingleton
class ProfileUseCases implements ProfileUseCasesContract {
  final ProfileRepo _profileRepo;
  final StorageRepo storageRepo;
  const ProfileUseCases(this._profileRepo, this.storageRepo);

  @override
  Future<ExecuteGuard<ProfileEntity>> getProfile() async {
    return await _profileRepo.getProfile();
  }

  @override
  Future<ExecuteGuard<ProfileEntity>> updateProfile({
    required EditedProfileEntity editableProfile,
  }) async {
    if (editableProfile.avatar != null) {
      return await _profileRepo
          .presignedAvatarUrl(file: File(editableProfile.avatar ?? ''))
          .then((result) async {
            return result.when(
              success: (uploadReq) async {
                try {
                  final uploadResult = await storageRepo.upload(
                    uploadReq: uploadReq!,
                  );
                  return await uploadResult.when(
                    success: (_) async {
                      return await _profileRepo.updateProfile(
                        updateProfileReqEntity: editableProfile.copyWith(
                          avatar: uploadReq.filePath,
                        ),
                      );
                    },
                    failure: (error) async {
                      return .failure(errorInfo: error);
                    },
                  );
                } catch (e) {
                  return const .failure(
                    errorInfo: ErrorInfo(message: 'Failed to upload avatar'),
                  );
                }
              },
              failure: (failure) {
                return .failure(errorInfo: failure);
              },
            );
          });
    } else {
      return await _profileRepo.updateProfile(
        updateProfileReqEntity: editableProfile,
      );
    }
  }
}
