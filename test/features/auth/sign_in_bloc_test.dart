import 'package:bloc_test/bloc_test.dart';
import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:form_inputs/form_inputs.dart';
import 'package:formz/formz.dart';
import 'package:green/features/auth/auth/present/bloc/auth_bloc.dart';
import 'package:green/features/auth/sign_in/data/factories/auth_strategy_factory.dart';
import 'package:green/features/auth/sign_in/data/strategies/auth_strategy.dart';
import 'package:green/features/auth/sign_in/domain/entities/sign_in_req_entity.dart';
import 'package:green/features/auth/sign_in/domain/use_cases/sign_in_use_cases.dart';
import 'package:green/features/auth/sign_in/present/bloc/sign_in_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _MockSignInUseCases extends Mock implements SignInUseCases {}

class _MockAuthStrategy extends Mock implements AuthStrategy {}

class _MockAuthStrategyFactory extends Mock implements AuthStrategyFactory {}

class _MockAuthBloc extends Mock implements AuthBloc {}

void main() {
  late _MockSignInUseCases useCases;
  late _MockAuthStrategyFactory factory;
  late _MockAuthStrategy strategy;
  late _MockAuthBloc authBloc;

  setUpAll(() {
    registerFallbackValue(const AuthEvent.authToken());
    registerFallbackValue(AuthType.emailAndPass);
    registerFallbackValue(_MockAuthStrategy());
    registerFallbackValue(const SignInReqEntity());
  });

  setUp(() {
    useCases = _MockSignInUseCases();
    factory = _MockAuthStrategyFactory();
    strategy = _MockAuthStrategy();
    authBloc = _MockAuthBloc();
    when(
      () => factory.getStrategy(type: any(named: 'type')),
    ).thenReturn(strategy);
  });

  SignInBloc buildBloc() => SignInBloc(
    signInUseCases: useCases,
    authBloc: authBloc,
    strategyFactory: factory,
  );

  blocTest<SignInBloc, SignInState>(
    'dataChanged with empty inputs marks the form as failure',
    build: buildBloc,
    act: (bloc) => bloc.add(
      const SignInEvent.dataChanged(signInReq: SignInReqEntity()),
    ),
    expect: () => [
      const SignInState.loaded(
        signInReq: SignInReqEntity(),
        formzSubmissionStatus: FormzSubmissionStatus.failure,
      ),
    ],
  );

  blocTest<SignInBloc, SignInState>(
    'dataChanged with valid inputs marks the form as success',
    build: buildBloc,
    act: (bloc) => bloc.add(
      const SignInEvent.dataChanged(
        signInReq: SignInReqEntity(
          email: EmailFormInput.dirty('user@example.com'),
          password: PasswordFormInput.dirty('Passw0rd!'),
        ),
      ),
    ),
    expect: () => [
      const SignInState.loaded(
        signInReq: SignInReqEntity(
          email: EmailFormInput.dirty('user@example.com'),
          password: PasswordFormInput.dirty('Passw0rd!'),
        ),
        formzSubmissionStatus: FormzSubmissionStatus.success,
      ),
    ],
  );

  blocTest<SignInBloc, SignInState>(
    'signIn success syncs the auth token and asks for profile completion',
    build: buildBloc,
    setUp: () {
      when(
        () => useCases.signIn(
          strategy: any(named: 'strategy'),
          signInReq: any(named: 'signInReq'),
        ),
      ).thenAnswer((_) async => const ExecuteGuard.success(data: null));
    },
    act: (bloc) => bloc.add(
      const SignInEvent.signIn(type: AuthType.emailAndPass),
    ),
    expect: () => [
      const SignInState.loaded(
        signInReq: SignInReqEntity(),
        formzSubmissionStatus: FormzSubmissionStatus.inProgress,
      ),
      const SignInState.profileRequired(),
    ],
    verify: (_) {
      verify(
        () => factory.getStrategy(type: AuthType.emailAndPass),
      ).called(1);
      verify(
        () => useCases.signIn(
          strategy: strategy,
          signInReq: const SignInReqEntity(),
        ),
      ).called(1);
      verify(() => authBloc.add(const AuthEvent.authToken())).called(1);
    },
  );

  blocTest<SignInBloc, SignInState>(
    'signIn failure emits failure then restores the loaded form',
    build: buildBloc,
    setUp: () {
      when(
        () => useCases.signIn(
          strategy: any(named: 'strategy'),
          signInReq: any(named: 'signInReq'),
        ),
      ).thenAnswer(
        (_) async => const ExecuteGuard.failure(
          errorInfo: ErrorInfo(title: 'خطأ', message: 'بيانات خاطئة'),
        ),
      );
    },
    act: (bloc) => bloc.add(
      const SignInEvent.signIn(type: AuthType.emailAndPass),
    ),
    expect: () => [
      const SignInState.loaded(
        signInReq: SignInReqEntity(),
        formzSubmissionStatus: FormzSubmissionStatus.inProgress,
      ),
      const SignInState.failure(
        errorInfo: ErrorInfo(title: 'خطأ', message: 'بيانات خاطئة'),
      ),
      const SignInState.loaded(
        signInReq: SignInReqEntity(),
        formzSubmissionStatus: FormzSubmissionStatus.failure,
      ),
    ],
  );
}
