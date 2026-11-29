import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/auth/auth/domain/repo/auth_repo.dart';
import 'package:green/features/auth/auth/domain/usecases/auth_use_casees.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepo extends Mock implements AuthRepo {}

void main() {
  late _MockAuthRepo repo;

  setUp(() {
    repo = _MockAuthRepo();
  });

  test('check verifies Firebase then the backend token', () async {
    when(() => repo.checkFirebase()).thenAnswer(
      (_) async => const ExecuteGuard.success(data: null),
    );
    when(() => repo.check()).thenAnswer(
      (_) async => const ExecuteGuard.success(data: null),
    );

    final result = await AuthUseCases(authRepo: repo).check();

    expect(result.toString(), contains('success'));
    verify(() => repo.checkFirebase()).called(1);
    verify(() => repo.check()).called(1);
  });

  test('check stops when Firebase verification fails', () async {
    when(() => repo.checkFirebase()).thenAnswer(
      (_) async => const ExecuteGuard.failure(
        errorInfo: ErrorInfo(message: 'no user'),
      ),
    );

    final result = await AuthUseCases(authRepo: repo).check();

    expect(result.toString(), contains('failure'));
    verifyNever(() => repo.check());
  });

  test('authToken and signOut delegate to the repository', () async {
    when(() => repo.authToken()).thenAnswer(
      (_) async => const ExecuteGuard.success(data: null),
    );
    when(() => repo.signOut()).thenAnswer(
      (_) async => const ExecuteGuard.success(data: null),
    );

    final useCases = AuthUseCases(authRepo: repo);
    await useCases.authToken();
    await useCases.signOut();

    verify(() => repo.authToken()).called(1);
    verify(() => repo.signOut()).called(1);
  });
}
