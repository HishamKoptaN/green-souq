import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/auth/sign_in/present/views/widgets/sign_in_header.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: child));
    },
  );
}

void main() {
  testWidgets('renders the brand texts and logo', (tester) async {
    await tester.pumpWidget(wrap(const SignInHeader()));
    await tester.pump();

    expect(find.text('السوق الاخضر'), findsOneWidget);
    expect(find.text('Green Souq'), findsOneWidget);
    expect(find.text('الشبكة المتكاملة للاعمال الزراعية'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
  });
}
