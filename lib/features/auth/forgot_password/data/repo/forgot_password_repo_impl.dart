import 'package:injectable/injectable.dart';

import 'package:error_handler/error_handler.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/repo/forgot_pass_repo.dart';

@LazySingleton(as: ForgotPassRepo)
class ForgotPasswordRepositoryImpl implements ForgotPassRepo {
  final GoTrueClient _auth;

  ForgotPasswordRepositoryImpl(this._auth);

  @override
  Future<ExecuteGuard<void>> sendPassResetEmail({required String email}) async {
    try {
      await _auth.resetPasswordForEmail(email);
      return const ExecuteGuard.success(data: null);
    } catch (e) {
      return ExecuteGuard.failure(
        errorInfo: ErrorHandler.handle(error: e),
      );
    }
  }
}
