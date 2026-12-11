import 'package:error_handler/error_handler.dart';
import 'package:green/features/auth/sign_in/domain/entities/sign_in_req_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'auth_strategy.dart';

@Named('email_and_password_auth')
@Injectable(as: AuthStrategy)
class EmailAndPassword implements AuthStrategy {
  @factoryMethod
  EmailAndPassword();

  @override
  Future<ExecuteGuard<void>> signIn({
    required SignInReqEntity signInReq,
  }) async {
    try {
      final response = await Supabase.instance.client.auth.signInWithPassword(
        email: signInReq.email?.value ?? '',
        password: signInReq.password?.value ?? '',
      );
      if (response.session == null) {
        return const ExecuteGuard.failure(
          errorInfo: ErrorInfo(title: 'فشل', message: 'فشل في تسجيل الدخول'),
        );
      }
      return const ExecuteGuard.success(data: null);
    } catch (error, st) {
      return ExecuteGuard.failure(
        errorInfo: ErrorHandler.handle(error: error, stackTrace: st),
      );
    }
  }
}
