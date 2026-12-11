import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:green/core/config/supabase_config.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:error_handler/error_handler.dart';

import '../../../../../core/utils/api_error_details.dart';
import '../../../../profile/data/datasources/supabase_profile_data_source.dart';
import '../../domain/entities/sign_up_req_entity.dart';
import '../../domain/repo/sign_up_repo.dart';

@Injectable(as: SignUpRepo)
class SignUpRepoImpl implements SignUpRepo {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  SignUpRepoImpl();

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

      await _persistProfile(
        name: signUpReq.name?.value ?? '',
        phone: signUpReq.phone?.value ?? '',
        userType: signUpReq.userType,
        address: signUpReq.address,
        latitude: signUpReq.latitude?.value,
        longitude: signUpReq.longitude?.value,
        isGuest: _firebaseAuth.currentUser?.isAnonymous ?? false,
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

  Future<void> _persistProfile({
    required String name,
    required String phone,
    required UserType? userType,
    String address = '',
    String? latitude,
    String? longitude,
    bool isGuest = false,
  }) async {
    final user = _firebaseAuth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(code: 'no-user', message: 'No authenticated user found');
    }

    if (SupabaseConfig.isConfigured) {
      await SupabaseProfileDataSource(Supabase.instance.client).completeProfile(
        name: name,
        userType: userType?.name ?? '',
      );
      return;
    }

    await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
      'firebaseUid': user.uid,
      'name': name,
      'phone': phone,
      'userType': userType?.name,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'isGuest': isGuest,
      'updatedAt': FieldValue.serverTimestamp(),
      'createdAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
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
      await _persistProfile(
        name: name,
        phone: _firebaseAuth.currentUser?.phoneNumber ?? '',
        userType: userType,
        isGuest: _firebaseAuth.currentUser?.isAnonymous ?? false,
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
