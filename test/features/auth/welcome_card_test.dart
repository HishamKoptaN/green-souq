import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:formz/formz.dart';
import 'package:green/features/auth/sign_in/domain/entities/sign_in_req_entity.dart';
import 'package:green/features/auth/sign_in/present/views/widgets/welcome_card.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(
        home: Scaffold(body: SingleChildScrollView(child: child)),
      );
    },
  );
}

void main() {
  testWidgets('renders welcome copy and a disabled submit button', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        const WelcomeCart(
          signInReq: SignInReqEntity(),
          formzSubmissionStatus: FormzSubmissionStatus.initial,
        ),
      ),
    );
    await tester.pump();

    expect(
      find.text('أهلاً بك! سجّل دخولك للوصول إلى شبكة السوق الأخضر'),
      findsOneWidget,
    );
    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
  });

  testWidgets('enables submit button when the form is valid', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const WelcomeCart(
          signInReq: SignInReqEntity(),
          formzSubmissionStatus: FormzSubmissionStatus.success,
        ),
      ),
    );
    await tester.pump();

    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNotNull);
  });
}
