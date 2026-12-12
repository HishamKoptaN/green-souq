import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/auth/sign_up/domain/entities/sign_up_req_entity.dart';
import 'package:green/features/auth/sign_up/present/views/types/farmer/farmer_sign_up_view.dart';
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
  testWidgets('renders farmer registration fields', (tester) async {
    await tester.pumpWidget(
      _wrap(const FarmerSignUpForm(signUpReq: SignUpReqEntity())),
    );
    await tester.pump();

    expect(find.text('رقم الهاتف'), findsWidgets);
    expect(find.text('+20'), findsOneWidget);
    expect(find.text('البريد الإلكتروني'), findsWidgets);
    expect(find.byType(TextFormField), findsWidgets);
  });
}
