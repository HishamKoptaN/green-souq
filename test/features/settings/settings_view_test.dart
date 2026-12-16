import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/blocs/theme_bloc.dart';
import 'package:green/core/di/dependency_injection.dart';
import 'package:green/features/auth/auth/present/bloc/auth_bloc.dart';
import 'package:green/features/settings/present/views/settings_view.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:path_provider/path_provider.dart';

class _MockAuthBloc extends Mock implements AuthBloc {}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (_) async => '/tmp/hydrated_settings',
        );
    HydratedBloc.storage = await HydratedStorage.build(
      storageDirectory: HydratedStorageDirectory(
        (await getTemporaryDirectory()).path,
      ),
    );
  });

  setUp(() {
    getIt.reset();
    getIt.registerSingleton<ThemeBloc>(ThemeBloc());
    getIt.registerSingleton<AuthBloc>(_MockAuthBloc());
  });

  testWidgets('shows 2FA and active sessions sections', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) => const MaterialApp(home: SettingsView()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('الإعدادات'), findsWidgets);
    expect(find.text('التحقق بخطوتين (2FA)'), findsOneWidget);
    expect(find.text('الجلسات النشطة'), findsOneWidget);
    expect(find.text('الجلسة الحالية'), findsOneWidget);
    expect(find.text('إنهاء الجلسات الأخرى'), findsOneWidget);
    expect(find.text('المساعدة'), findsOneWidget);
    expect(find.text('إعادة عرض الإرشادات'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('تسجيل الخروج'), 200);
    expect(find.text('تسجيل الخروج'), findsOneWidget);
  });
}
