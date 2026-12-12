import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:formz/formz.dart';
import 'package:green/features/auth/sign_up/domain/entities/sign_up_req_entity.dart';
import 'package:green/features/auth/sign_up/present/views/types/sales_engineer/sales_engineer_sign_up_body.dart';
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
  testWidgets('renders the sales engineer sign-up form fields', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const SalesEngineerSignUpBody(
          signUpReq: SignUpReqEntity(),
          formzSubmissionStatus: FormzSubmissionStatus.initial,
        ),
      ),
    );
    await tester.pump();

    expect(find.text('الاسم'), findsWidgets);
    expect(find.text('رقم الهاتف'), findsWidgets);
    expect(find.text('البريد الإلكتروني'), findsWidgets);
    expect(find.text('+20'), findsOneWidget);
    expect(find.byType(TextFormField), findsWidgets);
  });
}
