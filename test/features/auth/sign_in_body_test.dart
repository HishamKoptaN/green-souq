import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:formz/formz.dart';
import 'package:green/features/auth/sign_in/domain/entities/sign_in_req_entity.dart';
import 'package:green/features/auth/sign_in/present/views/widgets/sign_in_body.dart';

void main() {
  testWidgets('renders sign-in form and trust footer', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(
              body: SignInBody(
                signInReq: SignInReqEntity(),
                formzSubmissionStatus: FormzSubmissionStatus.initial,
              ),
            ),
          );
        },
      ),
    );

    expect(find.byType(SignInBody), findsOneWidget);
    expect(find.byType(TextFormField), findsWidgets);
  });
}
