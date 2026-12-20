import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/legal/present/views/terms_and_conditions_view.dart';

void main() {
  testWidgets('renders the terms and conditions sections', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(home: TermsAndConditionsView());
        },
      ),
    );

    expect(find.text('الأحكام والشروط'), findsOneWidget);
    expect(find.text('شروط الاستخدام'), findsOneWidget);
    expect(find.text('1. قبول الشروط والأحكام'), findsOneWidget);
  });
}
