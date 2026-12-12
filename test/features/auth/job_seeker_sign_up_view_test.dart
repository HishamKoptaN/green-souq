import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/auth/sign_up/domain/entities/sign_up_req_entity.dart';
import 'package:green/features/auth/sign_up/present/views/types/job_seeker/job_seeker_sign_up_view.dart';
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
  testWidgets('renders job seeker registration fields', (tester) async {
    await tester.pumpWidget(
      _wrap(const JobSeekerSignUpView(signUpReq: SignUpReqEntity())),
    );
    await tester.pump();

    expect(find.text('تسجيل باحث عن عمل'), findsOneWidget);
    expect(find.text('الاسم الكامل'), findsWidgets);
    expect(find.byType(TextFormField), findsWidgets);
  });
}
