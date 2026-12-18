import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/config/supabase_config.dart';
import '../models/profile_res_model.dart';
import '../models/update_profile_req_model.dart';

/// مصدر بيانات الملف الشخصي عبر Supabase (الهوية Supabase Auth).
class SupabaseProfileDataSource {
  SupabaseProfileDataSource(this._client);

  final SupabaseClient _client;

  String get _uid => SupabaseConfig.currentUserId ?? 'anonymous';

  static const String _columns =
      'user_id,user_type,avatar,name,username,bio,address,latitude,longitude,'
      'phone,created_at,verified,facebook,whatsapp,instagram,tiktok';

  Future<ProfileModel> getProfile() async {
    final row = await _client
        .from('profiles')
        .select(_columns)
        .eq('user_id', _uid)
        .maybeSingle();
    if (row != null) {
      return mapProfile(Map<String, dynamic>.from(row));
    }

    final inserted = await _client
        .from('profiles')
        .insert({
          'user_id': _uid,
          'name': SupabaseConfig.displayName,
          'phone': SupabaseConfig.phone,
        })
        .select(_columns)
        .single();
    return mapProfile(Map<String, dynamic>.from(inserted));
  }

  /// إنشاء/تحديث الملف الشخصي بعد اختيار نوع المستخدم.
  Future<void> completeProfile({
    required String name,
    required String userType,
  }) async {
    await _client.from('profiles').upsert({
      'user_id': _uid,
      'name': name,
      'user_type': userType,
      'phone': SupabaseConfig.phone,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    }, onConflict: 'user_id');
  }

  Future<ProfileModel> updateProfile(UpdateProfileReqModel update) async {
    final patch = update.toJson();
    final avatar = patch['avatar'];
    if (avatar is String && avatar.isNotEmpty && !avatar.startsWith('http')) {
      final file = File(avatar);
      if (await file.exists()) {
        final ext = avatar.contains('.') ? avatar.split('.').last : 'jpg';
        final path = 'profiles/$_uid/avatar_${DateTime.now().millisecondsSinceEpoch}.$ext';
        await _client.storage.from('avatars').upload(
              path,
              file,
              fileOptions: const FileOptions(upsert: true),
            );
        patch['avatar'] = _client.storage.from('avatars').getPublicUrl(path);
      }
    }
    final row = await _client
        .from('profiles')
        .update(patch)
        .eq('user_id', _uid)
        .select(_columns)
        .maybeSingle();
    if (row == null) {
      throw StateError('لا يوجد ملف شخصي للتحديث');
    }
    return mapProfile(Map<String, dynamic>.from(row));
  }

  /// تحويل صف Supabase إلى نموذج الملف الشخصي المستخدم في الواجهة.
  static ProfileModel mapProfile(Map<String, dynamic> row) {
    return ProfileModel(
      id: (row['user_id'] as String?)?.hashCode ?? 0,
      userType: row['user_type'] as String?,
      avatar: row['avatar'] as String?,
      name: row['name'] as String?,
      username: row['username'] as String?,
      bio: row['bio'] as String?,
      address: row['address'] as String?,
      latitude: row['latitude']?.toString(),
      longitude: row['longitude']?.toString(),
      phone: row['phone'] as String?,
      createdAt: row['created_at'] as String? ?? '',
      verified: row['verified'] as bool? ?? false,
      facebook: row['facebook'] as String?,
      whatsapp: row['whatsapp'] as String?,
      instagram: row['instagram'] as String?,
      tiktok: row['tiktok'] as String?,
    );
  }
}
