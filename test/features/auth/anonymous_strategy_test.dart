import 'package:firebase_auth/firebase_auth.dart';
import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/auth/sign_in/data/strategies/anonymous_strategy.dart';
import 'package:green/features/auth/sign_in/domain/entities/sign_in_req_entity.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuth extends Mock implements FirebaseAuth {}

class _MockUser extends Mock implements User {}

void main() {
  test('reuses the existing anonymous session instead of creating a new UID',
      () async {
    final auth = _MockAuth();
    final user = _MockUser();
    when(() => auth.currentUser).thenReturn(user);
    when(() => user.isAnonymous).thenReturn(true);

    final result = await AnonymousStrategy(auth).signIn(
      signInReq: const SignInReqEntity(),
    );

    expect(result, isA<Success<void>>());
    verifyNever(() => auth.signInAnonymously());
  });
}
