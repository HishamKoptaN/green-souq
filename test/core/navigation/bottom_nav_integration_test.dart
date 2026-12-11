import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:error_handler/error_handler.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:green/core/blocs/theme_bloc.dart';
import 'package:green/features/auth/auth/present/bloc/auth_bloc.dart';
import 'package:green/core/di/dependency_injection.dart';
import 'package:green/features/auth/sign_up/domain/entities/sign_up_req_entity.dart';
import 'package:green/features/profile/domain/entities/profile_entity.dart';
import 'package:green/features/profile/domain/use_cases/profile_use_cases.dart';
import 'package:green/features/posts/posts/present/bloc/posts_bloc.dart';
import 'package:green/features/profile/present/bloc/profile_bloc.dart';
import 'package:green/scaffold_with_nav_bar.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:path_provider/path_provider.dart';

class _MockProfileUseCases extends Mock implements ProfileUseCases {}

class _MockPostsBloc extends Mock implements PostsBloc {}

class _MockAuthBloc extends Mock implements AuthBloc {}

StatefulShellBranch _branch(String path) => StatefulShellBranch(
  routes: [
    GoRoute(path: path, builder: (_, _) => Scaffold(body: Text(path))),
  ],
);

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    const MethodChannel('plugins.flutter.io/path_provider')
        .setMockMethodCallHandler((_) async => '/tmp/hydrated_nav_integration');
    HydratedBloc.storage = await HydratedStorage.build(
      storageDirectory: HydratedStorageDirectory(
        (await getTemporaryDirectory()).path,
      ),
    );
  });

  setUp(() async {
    final useCases = _MockProfileUseCases();
    when(() => useCases.getProfile()).thenAnswer(
      (_) async => ExecuteGuard.success(
        data: const ProfileEntity(id: 1, userType: UserType.jobSeeker),
      ),
    );
    final bloc = ProfileBloc(useCases);
    bloc.add(const ProfileEvent.getProfile());
    await bloc.stream.firstWhere((s) => s.profile != null);
    getIt.reset();
    final authBloc = _MockAuthBloc();
    when(() => authBloc.state).thenReturn(const AuthState.authenticated());
    when(() => authBloc.stream).thenAnswer(
      (_) => Stream.value(const AuthState.authenticated()),
    );
    getIt.registerSingleton<ThemeBloc>(ThemeBloc());
    getIt.registerSingleton<AuthBloc>(authBloc);
    getIt.registerSingleton<ProfileBloc>(bloc);
    getIt.registerSingleton<PostsBloc>(_MockPostsBloc());
  });

  GoRouter buildRouter() {
    return GoRouter(
      initialLocation: '/home',
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (_, _, shell) => ScaffoldWithNavBar(navigationShell: shell),
          branches: [
            _branch('/home'),
            _branch('/shops'),
            _branch('/engineers'),
            _branch('/jobs'),
            _branch('/products-coming-soon'),
            _branch('/profile'),
            _branch('/settings'),
          ],
        ),
      ],
    );
  }

  testWidgets('tab taps change branch for jobSeeker', (tester) async {
    final router = buildRouter();
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) => MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pumpAndSettle(const Duration(milliseconds: 100));

    expect(find.text('الوظائف'), findsOneWidget);
    await tester.tap(find.text('الوظائف'));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(router.state.uri.path, '/jobs');

    await tester.tap(find.text('الإعدادات'));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(router.state.uri.path, '/settings');

    await tester.tap(find.text('حسابي'));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(router.state.uri.path, '/profile');

    await tester.tap(find.text('الرئيسية').last);
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(router.state.uri.path, '/home');
  });

  testWidgets('guest sees all app sections in the bottom bar', (tester) async {
    await getIt.unregister<AuthBloc>();
    final guestAuth = _MockAuthBloc();
    when(() => guestAuth.state).thenReturn(const AuthState.unauthenticated());
    when(() => guestAuth.stream).thenAnswer(
      (_) => Stream.value(const AuthState.unauthenticated()),
    );
    getIt.registerSingleton<AuthBloc>(guestAuth);

    final router = buildRouter();
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) => MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pumpAndSettle(const Duration(milliseconds: 100));

    expect(find.text('المحلات'), findsOneWidget);
    expect(find.text('المهندسين'), findsOneWidget);
    expect(find.text('الوظائف'), findsOneWidget);
    expect(find.text('المنتجات'), findsOneWidget);

    await tester.tap(find.text('المهندسين'));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(router.state.uri.path, '/engineers');
  });


  testWidgets('guest bottom bar fits a small 360px phone', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await getIt.unregister<AuthBloc>();
    final guestAuth = _MockAuthBloc();
    when(() => guestAuth.state).thenReturn(const AuthState.unauthenticated());
    when(() => guestAuth.stream).thenAnswer(
      (_) => Stream.value(const AuthState.unauthenticated()),
    );
    getIt.registerSingleton<AuthBloc>(guestAuth);

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(360, 690),
        builder: (_, _) => MaterialApp.router(routerConfig: buildRouter()),
      ),
    );
    await tester.pumpAndSettle(const Duration(milliseconds: 100));

    for (final label in [
      'الرئيسية',
      'المحلات',
      'المهندسين',
      'الوظائف',
      'المنتجات',
      'حسابي',
      'الإعدادات',
    ]) {
      expect(
        find.descendant(
          of: find.byType(BottomNavigationBar),
          matching: find.text(label),
        ),
        findsOneWidget,
        reason: 'tab: $label',
      );
    }
    expect(tester.takeException(), isNull);
  });


  testWidgets('guest gets a sign-in hint on personal sections', (tester) async {
    await getIt.unregister<AuthBloc>();
    final guestAuth = _MockAuthBloc();
    when(() => guestAuth.state).thenReturn(const AuthState.unauthenticated());
    when(() => guestAuth.stream).thenAnswer(
      (_) => Stream.value(const AuthState.unauthenticated()),
    );
    getIt.registerSingleton<AuthBloc>(guestAuth);

    final router = buildRouter();
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) => MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pumpAndSettle(const Duration(milliseconds: 100));

    await tester.tap(
      find.descendant(
        of: find.byType(BottomNavigationBar),
        matching: find.text('حسابي'),
      ),
    );
    await tester.pumpAndSettle(const Duration(milliseconds: 100));

    expect(find.text('تسجيل الدخول مطلوب'), findsOneWidget);
    expect(router.state.uri.path, '/profile');
  });

}
