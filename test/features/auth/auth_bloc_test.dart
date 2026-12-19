import 'dart:async';

import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/auth/auth/domain/usecases/auth_use_casees.dart';
import 'package:green/features/auth/auth/present/bloc/auth_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _MockUseCases extends Mock implements AuthUseCases {}

void main() {
  late _MockUseCases useCases;

  setUp(() {
    useCases = _MockUseCases();
    when(() => useCases.check()).thenAnswer(
      (_) async => const ExecuteGuard.success(data: null),
    );
    when(() => useCases.signOut()).thenAnswer(
      (_) async => const ExecuteGuard.success(data: null),
    );
  });

  test('check emits authenticated when the session is valid', () async {
    when(() => useCases.check()).thenAnswer(
      (_) async => const ExecuteGuard.success(data: null),
    );
    final bloc = AuthBloc(authUseCases: useCases);
    final states = <AuthState>[];
    final sub = bloc.stream.listen(states.add);

    final completer = Completer<void>();
    bloc.add(AuthEvent.check(onComplete: completer));
    await completer.future;
    await pumpEventQueue();

    expect(
      states.last.maybeWhen(authenticated: () => true, orElse: () => false),
      isTrue,
    );
    await sub.cancel();
    await bloc.close();
  });

  test('check emits unauthenticated when the session is missing', () async {
    when(() => useCases.check()).thenAnswer(
      (_) async => const ExecuteGuard.failure(errorInfo: ErrorInfo(message: 'no session')),
    );
    final bloc = AuthBloc(authUseCases: useCases);
    final states = <AuthState>[];
    final sub = bloc.stream.listen(states.add);

    final completer = Completer<void>();
    bloc.add(AuthEvent.check(onComplete: completer));
    await completer.future;
    await pumpEventQueue();

    expect(
      states.last.maybeWhen(unauthenticated: () => true, orElse: () => false),
      isTrue,
    );
    await sub.cancel();
    await bloc.close();
  });

  test('signedOut emits unauthenticated', () async {
    when(() => useCases.signOut()).thenAnswer(
      (_) async => const ExecuteGuard.success(data: null),
    );
    final bloc = AuthBloc(authUseCases: useCases);
    final states = <AuthState>[];
    final sub = bloc.stream.listen(states.add);

    await bloc.signOut();

    expect(
      states.last.maybeWhen(unauthenticated: () => true, orElse: () => false),
      isTrue,
    );
    await sub.cancel();
    await bloc.close();
  });
}
