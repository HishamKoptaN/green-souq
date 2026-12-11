import 'package:error_handler/error_handler.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../../core/utils/database/shared_pref_helper.dart';
import '../../../../../core/utils/services/auth_storage_service.dart';
import '../../domain/repo/auth_repo.dart';

@Singleton(as: AuthRepo)
class AuthRepoImpl implements AuthRepo {
  final AuthStorageService _authStorageService;

  AuthRepoImpl(this._authStorageService);

  GoTrueClient get _auth => Supabase.instance.client.auth;

  @override
  Future<ExecuteGuard<void>> checkFirebase() => check();

  @override
  Future<ExecuteGuard<void>> check() async {
    try {
      if (_auth.currentSession == null) {
        return const ExecuteGuard.failure(errorInfo: ErrorInfo(message: ''));
      }
      return const ExecuteGuard.success(data: null);
    } catch (e) {
      return ExecuteGuard.failure(errorInfo: ErrorHandler.handle(error: e));
    }
  }

  @override
  Future<ExecuteGuard<void>> authToken() async {
    try {
      final token = _auth.currentSession?.accessToken;
      if (token == null || token.trim().isEmpty) {
        return const ExecuteGuard.failure(
          errorInfo: ErrorInfo(message: 'فشل في الحصول على توكن الدخول'),
        );
      }
      await _authStorageService.storeJwtToken(token);
      return const ExecuteGuard.success(data: null);
    } catch (e) {
      return ExecuteGuard.failure(errorInfo: ErrorHandler.handle(error: e));
    }
  }

  @override
  Future<ExecuteGuard<void>> deleteGuestAccount() async {
    try {
      await _auth.signOut();
      await SharedPrefHelper.clearAllSecuredData();
      await SharedPrefHelper.clearAllData();
      return const ExecuteGuard.success(data: null);
    } catch (e, st) {
      return ExecuteGuard.failure(
        errorInfo: ErrorHandler.handle(error: e, stackTrace: st),
      );
    }
  }

  @override
  Future<ExecuteGuard<void>> signOut() async {
    try {
      await _auth.signOut();
      await _authStorageService.clearJwtToken();
      await SharedPrefHelper.clearAllSecuredData();
      await SharedPrefHelper.clearAllData();
      return const ExecuteGuard.success(data: null);
    } catch (e, st) {
      return ExecuteGuard.failure(
        errorInfo: ErrorHandler.handle(error: e, stackTrace: st),
      );
    }
  }
}
