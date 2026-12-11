import 'package:error_handler/error_handler.dart';
import 'package:green/features/auth/sign_in/data/strategies/auth_strategy.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/entities/sign_in_req_entity.dart';

@Named('anonymous_auth')
@Injectable(as: AuthStrategy)
class AnonymousStrategy implements AuthStrategy {
  AnonymousStrategy({GoTrueClient? auth})
      : _auth = auth ?? Supabase.instance.client.auth;

  final GoTrueClient _auth;

  @override
  Future<ExecuteGuard<void>> signIn({
    required SignInReqEntity signInReq,
  }) async {
    try {
      final auth = _auth;
      // إعادة استخدام جلسة الزائر المخزنة محلياً بدل إنشاء UID جديد كل مرة.
      if (auth.currentUser != null) {
        return const ExecuteGuard.success(data: null);
      }
      final response = await auth.signInAnonymously();
      if (response.session == null) {
        return const ExecuteGuard.failure(
          errorInfo: ErrorInfo(title: 'فشل', message: 'فشل في الدخول كزائر'),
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
