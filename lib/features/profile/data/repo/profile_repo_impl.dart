import 'dart:io';

import 'package:error_handler/error_handler.dart';
import 'package:green/config/env_config.dart';
import 'package:green/core/config/supabase_config.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../storage/data/mapper/mapper.dart';
import '../../../storage/domain/entities/upload_req_entity.dart';
import '../../domain/entities/edited_profile_entity.dart';
import '../../domain/entities/profile_entity.dart';
import '../../domain/repo/profile_repo.dart';
import '../datasources/profile_api.dart';
import '../datasources/supabase_profile_data_source.dart';
import '../mappers/update_profile_mapper.dart';
import '../models/presigned/presigned_url_req_model.dart';
import '../mappers/profile_model_mapper.dart';

@LazySingleton(as: ProfileRepo)
class ProfileRepoImpl implements ProfileRepo {
  final ProfileApi _profileApi;

  const ProfileRepoImpl(this._profileApi);

  SupabaseProfileDataSource? get _supabase {
    if (!SupabaseConfig.isConfigured) return null;
    return SupabaseProfileDataSource(Supabase.instance.client);
  }

  String get _email {
    if (!SupabaseConfig.isConfigured) return '';
    return Supabase.instance.client.auth.currentUser?.email ?? '';
  }

  String? get _displayName {
    if (!SupabaseConfig.isConfigured) return null;
    final metadata = Supabase.instance.client.auth.currentUser?.userMetadata;
    final name = metadata?['full_name'] ?? metadata?['name'];
    return name?.toString();
  }

  @override
  Future<ExecuteGuard<ProfileEntity>> getProfile() async {
    try {
      final supabase = _supabase;
      final res = supabase != null
          ? await supabase.getProfile()
          : await _profileApi.getProfile();
      return .success(data: res.toEntity(email: _email, googleName: _displayName));
    } catch (e, st) {
      return .failure(
        errorInfo: ErrorHandler.handle(stackTrace: st, error: e),
      );
    }
  }

  @override
  Future<ExecuteGuard<UploadReqEntity>> presignedAvatarUrl({
    required File file,
  }) async {
    try {
      // رفع مباشر إلى Cloudinary عند توفر Preset؛ وإلا المسار الموقّع عبر الخادم.
      final env = EnvConfig.config;
      if (env.cloudinaryCloudName.isNotEmpty &&
          env.cloudinaryUploadPreset.isNotEmpty) {
        return .success(
          data: UploadReqEntity(
            disk: 'cloudinary',
            file: file,
            uploadUrl:
                'https://api.cloudinary.com/v1_1/${env.cloudinaryCloudName}/image/upload',
            filePath: 'avatars',
          ),
        );
      }
      return await _profileApi
          .presignedAvatarUrl(
            presignedUrlReqModel: PresignedUrlReqModel(
              extensionProperty: file.path.split('.').last,
            ),
          )
          .then((res) async {
            return .success(data: res.toUploadReqEntity(file: file));
          });
    } catch (e, st) {
      return .failure(
        errorInfo: ErrorHandler.handle(stackTrace: st, error: e),
      );
    }
  }

  @override
  Future<ExecuteGuard<ProfileEntity>> updateProfile({
    required EditedProfileEntity updateProfileReqEntity,
  }) async {
    try {
      final supabase = _supabase;
      final model = updateProfileReqEntity.toModel();
      final res = supabase != null
          ? await supabase.updateProfile(model)
          : await _profileApi.updateProfile(updateProfileReqModel: model);
      return .success(data: res.toEntity(email: _email, googleName: _displayName));
    } catch (e, st) {
      return .failure(
        errorInfo: ErrorHandler.handle(stackTrace: st, error: e),
      );
    }
  }
}
