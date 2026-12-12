import 'package:error_handler/error_handler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:green/core/utils/services/auth_storage_service.dart';
import 'package:green/features/auth/auth/data/repo/auth_repo_impl.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class _MockAuth extends Mock implements GoTrueClient {}

class _MockSession extends Mock implements Session {}

class _MockStorage extends Mock implements AuthStorageService {}

void main() {
  late _MockAuth auth;
  late _MockSession session;
  late _MockStorage storage;

  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
          (call) async => switch (call.method) {
            'deleteAll' => true,
            'delete' => true,
            'write' => true,
            _ => null,
          },
        );
    auth = _MockAuth();
    session = _MockSession();
    storage = _MockStorage();
    when(() => storage.storeJwtToken(any())).thenAnswer((_) async {});
    when(() => storage.clearJwtToken()).thenAnswer((_) async {});
  });

  AuthRepoImpl build() => AuthRepoImpl(storage, auth);

  test('check succeeds when a Supabase session exists', () async {
    when(() => auth.currentSession).thenReturn(session);

    final result = await build().check();

    expect(result, isA<Success<void>>());
  });

  test('check fails when there is no session', () async {
    when(() => auth.currentSession).thenReturn(null);

    final result = await build().check();

    expect(result, isA<Failure<void>>());
  });

  test('authToken stores the current access token', () async {
    when(() => auth.currentSession).thenReturn(session);
    when(() => session.accessToken).thenReturn('token-123');

    final result = await build().authToken();

    expect(result, isA<Success<void>>());
    verify(() => storage.storeJwtToken('token-123')).called(1);
  });

  test('signOut signs out of Supabase and clears the stored token', () async {
    when(() => auth.signOut()).thenAnswer((_) async {});

    final result = await build().signOut();

    expect(result, isA<Success<void>>());
    verify(() => auth.signOut()).called(1);
    verify(() => storage.clearJwtToken()).called(1);
  });
}
