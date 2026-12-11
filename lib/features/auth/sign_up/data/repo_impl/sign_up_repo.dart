import 'package:error_handler/error_handler.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../profile/data/datasources/supabase_profile_data_source.dart';
import '../../domain/entities/sign_up_req_entity.dart';
import '../../domain/repo/sign_up_repo.dart';

@Injectable(as: SignUpRepo)
class SignUpRepoImpl implements SignUpRepo {
  final SupabaseClient _client;

  SignUpRepoImpl(this._client);

  @override
  Future<ExecuteGuard<void>> signUp({
    required SignUpReqEntity signUpReq,
  }) async {
    try {
      final email = signUpReq.email?.value ?? '';
      final password = signUpReq.password?.value ?? '';
      final response = await _client.auth.signUp(
        email: email,
        password: password,
      );
      if (response.user == null && response.session == null) {
        return const ExecuteGuard.failure(
          errorInfo: ErrorInfo(title: 'فشل', message: 'تعذر إنشاء الحساب'),
        );
      }
      await _persistProfile(
        name: signUpReq.name?.value ?? '',
        phone: signUpReq.phone?.value ?? '',
        userType: signUpReq.userType,
        address: signUpReq.address,
        latitude: signUpReq.latitude?.value,
        longitude: signUpReq.longitude?.value,
      );
      return const ExecuteGuard.success(data: null);
    } catch (e, st) {
      await FirebaseCrashlytics.instance.recordError(
        e,
        st,
        reason: 'Supabase sign up failed: $e',
      );
      return ExecuteGuard.failure(errorInfo: ErrorHandler.handle(error: e));
    }
  }

  Future<void> _persistProfile({
    required String name,
    required String phone,
    required UserType? userType,
    String address = '',
    String? latitude,
    String? longitude,
  }) async {
    final uid = _client.auth.currentUser?.id;
    if (uid == null) {
      throw StateError('No authenticated Supabase user');
    }
    await SupabaseProfileDataSource(_client).completeProfile(
      name: name,
      userType: userType?.name ?? '',
    );
  }

  @override
  Future<ExecuteGuard<void>> completeProfile({
    required String name,
    required UserType userType,
  }) async {
    try {
      await _persistProfile(name: name, phone: '', userType: userType);
      return const ExecuteGuard.success(data: null);
    } catch (e, st) {
      await FirebaseCrashlytics.instance.recordError(
        e,
        st,
        reason: 'complete profile failed: $e',
      );
      return ExecuteGuard.failure(errorInfo: ErrorHandler.handle(error: e));
    }
  }
}
