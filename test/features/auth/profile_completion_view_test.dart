import 'dart:async';

import 'package:error_handler/error_handler.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/di/dependency_injection.dart';
import 'package:green/features/auth/auth_choice/present/views/profile_completion_view.dart';
import 'package:green/features/auth/sign_up/domain/entities/sign_up_req_entity.dart';
import 'package:green/features/auth/sign_up/domain/repo/sign_up_repo.dart';
import 'package:green/features/auth/sign_up/domain/use_cases/sign_up_use_cases.dart';
import 'package:mocktail/mocktail.dart';

class _FakeSignUpRepo extends Fake implements SignUpRepo {}

/// يعيد Future لا يكتمل أبداً لمحاكاة تعليق الشبكة.
class _HangingSignUpUseCases extends SignUpUseCases {
  _HangingSignUpUseCases() : super(_FakeSignUpRepo());

  @override
  Future<ExecuteGuard<void>> completeProfile({
    required String name,
    required UserType userType,
  }) {
    return Completer<ExecuteGuard<void>>().future;
  }
}

void main() {
  setUp(() async {
    await getIt.reset();
    getIt.registerSingleton<SignUpUseCases>(_HangingSignUpUseCases());
  });

  testWidgets('stops loading and shows an error when completion hangs', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ScreenUtilInit(
          designSize: const Size(375, 812),
          builder: (_, _) {
            return const ProfileCompletionView(
              isGuestOverride: true,
              initialNameOverride: '',
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('مزارع / صاحب مزرعة'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('مزارع / صاحب مزرعة'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('متابعة'));
    await tester.pumpAndSettle();
    await tester.tap(find.byWidgetPredicate((w) => w is FilledButton));
    await tester.pump();

    expect(find.text('جارٍ الحفظ...'), findsOneWidget);

    // بعد مهلة الـ 20 ثانية يجب ألا يظل الزر في حالة التحميل.
    await tester.pump(const Duration(seconds: 21));
    await tester.pumpAndSettle();

    expect(find.text('جارٍ الحفظ...'), findsNothing);
    expect(find.text('متابعة'), findsOneWidget);
    expect(find.byType(SnackBar), findsOneWidget);
  });
}
