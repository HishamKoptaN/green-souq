import 'package:injectable/injectable.dart';
import 'package:error_handler/error_handler.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/repo/change_pass_repo.dart';

@LazySingleton(as: ChangePassRepo)
class ChangePassRepositoryImpl implements ChangePassRepo {
  final GoTrueClient _auth;
  ChangePassRepositoryImpl(this._auth);
  @override
  Future<ExecuteGuard<void>> update({required String password}) async {
    try {
      await _auth.updateUser(UserAttributes(password: password));
      return const ExecuteGuard.success(data: null);
    } catch (e) {
      return ExecuteGuard.failure(
        errorInfo: ErrorHandler.handle(error: e),
      );
    }
  }
}
