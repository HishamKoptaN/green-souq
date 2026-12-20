import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/legal/present/views/privacy_policy_view.dart';

void main() {
  testWidgets('renders the privacy policy sections', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(home: PrivacyPolicyView());
        },
      ),
    );

    expect(find.text('سياسة الخصوصية'), findsWidgets);
    expect(find.text('1. جمع المعلومات واستخدامها'), findsOneWidget);
    expect(find.text('3. حماية بيانات المستخدمين'), findsOneWidget);
  });
}
