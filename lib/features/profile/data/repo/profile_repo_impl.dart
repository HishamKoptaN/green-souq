import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:green/core/config/supabase_config.dart';
import 'package:injectable/injectable.dart';
import 'package:error_handler/error_handler.dart';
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
import '../models/profile_res_model.dart';
import '../mappers/profile_model_mapper.dart';

@LazySingleton(as: ProfileRepo)
class ProfileRepoImpl implements ProfileRepo {
  final ProfileApi _profileApi;
  final FirebaseAuth _firebaseAuth;

  const ProfileRepoImpl(this._profileApi, this._firebaseAuth);

  SupabaseProfileDataSource? get _supabase {
    if (!SupabaseConfig.isConfigured) return null;
    return SupabaseProfileDataSource(Supabase.instance.client);
  }

  bool get _isGoogleUser {
    final user = _firebaseAuth.currentUser;
    if (user == null) return false;
    return user.providerData.any((info) => info.providerId == 'google.com');
  }

  String? get _googleName {
    final user = _firebaseAuth.currentUser;
    if (user == null) return null;
    if (user.displayName != null && user.displayName!.trim().isNotEmpty) {
      return user.displayName;
    }
    for (final info in user.providerData) {
      if (info.providerId == 'google.com' &&
          info.displayName != null &&
          info.displayName!.trim().isNotEmpty) {
        return info.displayName;
      }
    }
    return user.displayName;
  }

  Future<ProfileModel> _firestoreProfile() async {
    final uid = _firebaseAuth.currentUser?.uid;
    if (uid == null) {
      throw FirebaseAuthException(code: 'no-user', message: 'No authenticated user');
    }

    final ref = FirebaseFirestore.instance.collection('users').doc(uid);
    final snap = await ref.get();
    final data = snap.data() ?? <String, dynamic>{};
    final userType = (data['userType'] ?? data['user_type'])?.toString();
    final name = data['name']?.toString();

    if (!snap.exists) {
      await ref.set({
        'firebaseUid': uid,
        'name': name ?? _firebaseAuth.currentUser?.displayName,
        'phone': _firebaseAuth.currentUser?.phoneNumber,
        'userType': userType,
        'verified': false,
        'isGuest': _firebaseAuth.currentUser?.isAnonymous ?? false,
        'updatedAt': FieldValue.serverTimestamp(),
        'createdAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    }

    return ProfileModel(
      id: uid.hashCode,
      userType: userType,
      avatar: data['avatar']?.toString(),
      name: name ?? _firebaseAuth.currentUser?.displayName,
      username: data['username']?.toString(),
      bio: data['bio']?.toString(),
      address: data['address']?.toString(),
      latitude: data['latitude']?.toString(),
      longitude: data['longitude']?.toString(),
      phone: data['phone']?.toString() ?? _firebaseAuth.currentUser?.phoneNumber,
      verified: data['verified'] as bool? ?? false,
      facebook: data['facebook']?.toString(),
      whatsapp: data['whatsapp']?.toString(),
      instagram: data['instagram']?.toString(),
      tiktok: data['tiktok']?.toString(),
    );
  }

  @override
  Future<ExecuteGuard<ProfileEntity>> getProfile() async {
    try {
      final supabase = _supabase;
      ProfileModel res;
      if (supabase != null) {
        try {
          res = await supabase.getProfile();
        } catch (_) {
          res = await _firestoreProfile();
        }
      } else if (_firebaseAuth.currentUser?.uid != null) {
        res = await _firestoreProfile();
      } else {
        res = await _profileApi.getProfile();
      }
      final googleName = _isGoogleUser ? _googleName : null;
      return .success(
        data: res.toEntity(
          email: _firebaseAuth.currentUser?.email ?? '',
          googleName: googleName,
        ),
      );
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
      ProfileModel res;
      if (supabase != null) {
        try {
          res = await supabase.updateProfile(model);
        } catch (_) {
          final uid = _firebaseAuth.currentUser?.uid;
          if (uid == null) {
            throw FirebaseAuthException(code: 'no-user', message: 'No authenticated user');
          }
          await FirebaseFirestore.instance.collection('users').doc(uid).set(
            model.toJson(),
            SetOptions(merge: true),
          );
          res = await _firestoreProfile();
        }
      } else if (_firebaseAuth.currentUser?.uid != null) {
        final uid = _firebaseAuth.currentUser!.uid;
        await FirebaseFirestore.instance.collection('users').doc(uid).set(
          model.toJson(),
          SetOptions(merge: true),
        );
        res = await _firestoreProfile();
      } else {
        res = await _profileApi.updateProfile(updateProfileReqModel: model);
      }
      final googleName = _isGoogleUser ? _googleName : null;
      return .success(
        data: res.toEntity(
          email: _firebaseAuth.currentUser?.email ?? '',
          googleName: googleName,
        ),
      );
    } catch (e, st) {
      return .failure(
        errorInfo: ErrorHandler.handle(stackTrace: st, error: e),
      );
    }
  }
}
