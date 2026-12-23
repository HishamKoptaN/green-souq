import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:formz/formz.dart';
import 'package:green/core/widgets/loading/custom_circular_progress.dart';
import 'package:green/features/auth/sign_up/present/views/widgets/sign_up_actions.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: child));
    },
  );
}

void main() {
  testWidgets('disables submit until the form succeeds', (tester) async {
    await tester.pumpWidget(
      wrap(
        const SignUpActions(formzSubmissionStatus: FormzSubmissionStatus.initial),
      ),
    );
    await tester.pump();

    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
    expect(find.text('إنشاء الحساب'), findsOneWidget);
    expect(find.text('لديك حساب بالفعل؟'), findsOneWidget);
    expect(find.text('تسجيل الدخول'), findsOneWidget);
  });

  testWidgets('shows a progress indicator while submitting', (tester) async {
    await tester.pumpWidget(
      wrap(
        const SignUpActions(
          formzSubmissionStatus: FormzSubmissionStatus.inProgress,
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(CustomCircularProgress), findsOneWidget);
    expect(find.text('إنشاء الحساب'), findsNothing);
  });

  testWidgets('enables submit on success', (tester) async {
    await tester.pumpWidget(
      wrap(
        const SignUpActions(formzSubmissionStatus: FormzSubmissionStatus.success),
      ),
    );
    await tester.pump();

    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNotNull);
  });
}
