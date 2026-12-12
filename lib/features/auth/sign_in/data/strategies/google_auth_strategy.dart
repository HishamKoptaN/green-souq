import 'dart:developer';

import 'package:error_handler/error_handler.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:green/config/env_config.dart';
import 'package:green/features/auth/sign_in/domain/entities/sign_in_req_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'auth_strategy.dart';

@Named('google_auth')
@Injectable(as: AuthStrategy)
class GoogleAuthStrategy implements AuthStrategy {
  final GoogleSignIn _googleSignIn;

  GoogleAuthStrategy(this._googleSignIn);

  @override
  Future<ExecuteGuard<void>> signIn({
    required SignInReqEntity signInReq,
  }) async {
    try {
      final auth = Supabase.instance.client.auth;
      if (kIsWeb) {
        final launched = await auth.signInWithOAuth(
          OAuthProvider.google,
          redirectTo: EnvConfig.config.oauthRedirectUrl,
        );
        if (!launched) {
          return const ExecuteGuard.failure(
            errorInfo: ErrorInfo(
              title: 'فشل',
              message: 'فشل في الدخول بحساب Google',
            ),
          );
        }
        return const ExecuteGuard.success(data: null);
      }

      final googleAccount = await _googleSignIn.authenticate();
      final googleAuth = googleAccount.authentication;
      await auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: googleAuth.idToken ?? '',
      );
      return const ExecuteGuard.success(data: null);
    } catch (e, st) {
      log('Google Sign-In Error: $e', error: e, stackTrace: st);
      if (!kIsWeb) {
        await FirebaseCrashlytics.instance.recordError(
          e,
          st,
          reason: 'Google Sign-In failed: $e',
        );
      }
      return ExecuteGuard.failure(
        errorInfo: ErrorHandler.handle(error: e, stackTrace: st),
      );
    }
  }
}
