import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:green/core/config/supabase_config.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../../core/di/dependency_injection.dart';

import 'package:error_handler/error_handler.dart';

import '../../../../../core/utils/api_error_details.dart';
import '../../../../../core/utils/services/token_service.dart';
import '../../../../profile/data/datasources/supabase_profile_data_source.dart';
import '../../domain/entities/sign_up_req_entity.dart';
import '../../domain/repo/sign_up_repo.dart';
import '../data_sources/sign_up_api.dart';
import '../mappers/sign_up_mapper.dart';
import '../models/sign_up_req_model.dart';

@Injectable(as: SignUpRepo)
class SignUpRepoImpl implements SignUpRepo {
  final SignUpApi _api;
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  SignUpRepoImpl(this._api);

  @override
  Future<ExecuteGuard<void>> signUp({
    required SignUpReqEntity signUpReq,
  }) async {
    try {
      final email = signUpReq.email?.value ?? '';
      final password = signUpReq.password?.value ?? '';

      // Create the account directly; email-enumeration protection makes
      // "user-not-found" unreliable with recent firebase_auth versions.
      try {
        await _firebaseAuth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );
      } on FirebaseAuthException catch (e) {
        if (e.code != 'email-already-in-use') {
          rethrow;
        }
        await _firebaseAuth.signInWithEmailAndPassword(
          email: email,
          password: password,
        );
      }

      await _api.signUp(
        signUpReq.toModel(
          idToken: await getIt<TokenService>().getIdToken(forceRefresh: true),
        ),
      );

      return const ExecuteGuard.success(data: null);
    } catch (e, st) {
      await FirebaseCrashlytics.instance.recordError(
        e,
        st,
        reason: 'FirebaseAuthException during sign up: $e',
      );
      return ExecuteGuard.failure(errorInfo: mapApiError(e));
    }
  }

  @override
  Future<ExecuteGuard<void>> completeProfile({
    required String name,
    required UserType userType,
  }) async {
    try {
      if (SupabaseConfig.isConfigured) {
        await SupabaseProfileDataSource(
          Supabase.instance.client,
        ).completeProfile(name: name, userType: userType.name);
        return const ExecuteGuard.success(data: null);
      }
      final idToken = await getIt<TokenService>().getIdToken(
        forceRefresh: true,
      );
      await _api.signUp(
        SignUpReqModel(
          name: name,
          phone: _firebaseAuth.currentUser?.phoneNumber ?? '',
          userType: userType.name,
          idToken: idToken,
          isGuest: _firebaseAuth.currentUser?.isAnonymous ?? false,
        ),
      );
      return const ExecuteGuard.success(data: null);
    } catch (e, st) {
      await FirebaseCrashlytics.instance.recordError(
        e,
        st,
        reason: 'complete profile failed: $e',
      );
      return ExecuteGuard.failure(errorInfo: mapApiError(e));
    }
  }
}
