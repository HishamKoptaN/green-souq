import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/auth/sign_in/data/strategies/anonymous_strategy.dart';
import 'package:green/features/auth/sign_in/domain/entities/sign_in_req_entity.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class _MockAuth extends Mock implements GoTrueClient {}

class _MockUser extends Mock implements User {}

void main() {
  test('reuses the existing anonymous session instead of creating a new UID',
      () async {
    final auth = _MockAuth();
    final user = _MockUser();
    when(() => auth.currentUser).thenReturn(user);

    final result = await AnonymousStrategy(auth: auth).signIn(
      signInReq: const SignInReqEntity(),
    );

    expect(result, isA<Success<void>>());
    verifyNever(() => auth.signInAnonymously());
  });
}
