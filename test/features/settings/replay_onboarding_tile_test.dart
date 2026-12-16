import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:green/core/blocs/theme_bloc.dart';
import 'package:green/core/di/dependency_injection.dart';
import 'package:green/features/onboarding/domain/entities/onboarding_slide_entity.dart';
import 'package:green/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:green/features/onboarding/present/bloc/onboarding_bloc.dart';
import 'package:green/features/settings/present/widgets/replay_onboarding_tile.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:path_provider/path_provider.dart';

class _MockOnboardingRepository extends Mock implements OnboardingRepository {}

void main() {
  late _MockOnboardingRepository repository;
  late GoRouter router;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (_) async => '/tmp/hydrated_replay_tile',
        );
    HydratedBloc.storage = await HydratedStorage.build(
      storageDirectory: HydratedStorageDirectory(
        (await getTemporaryDirectory()).path,
      ),
    );
  });

  setUp(() {
    getIt.reset();
    repository = _MockOnboardingRepository();
    when(() => repository.isCompleted()).thenAnswer((_) async => true);
    when(() => repository.getSlides()).thenReturn(const [
      OnboardingSlideEntity(imagePath: 'slide-1.jpg', title: 'أهلاً'),
    ]);
    when(() => repository.resetCompleted()).thenAnswer((_) async {});
    getIt.registerSingleton<ThemeBloc>(ThemeBloc());
    getIt.registerSingleton<OnboardingBloc>(OnboardingBloc(repository));
    getIt<OnboardingBloc>().add(const OnboardingEvent.started());
    router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const Scaffold(body: ReplayOnboardingTile()),
        ),
        GoRoute(
          path: '/onboarding',
          builder: (_, _) => const Scaffold(body: Text('شاشة الإرشادات')),
        ),
      ],
    );
  });

  tearDown(() {
    router.dispose();
    getIt.reset();
  });

  testWidgets('shows the replay labels and opens onboarding', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) => MaterialApp.router(routerConfig: router),
      ),
    );

    expect(find.text('إعادة عرض الإرشادات'), findsOneWidget);
    expect(find.text('تصفح دليل التطبيق من البداية'), findsOneWidget);

    await tester.tap(find.text('إعادة عرض الإرشادات'));
    await tester.pumpAndSettle();

    expect(find.text('شاشة الإرشادات'), findsOneWidget);
    verify(() => repository.resetCompleted()).called(1);
  });
}
