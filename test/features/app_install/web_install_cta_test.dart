import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/app_install/present/views/widgets/web_install_cta_section.dart';

void main() {
  testWidgets('renders both web install actions', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(body: WebInstallCtaSection()),
          );
        },
      ),
    );

    expect(find.text('استخدم التطبيق على جهازك'), findsOneWidget);
    expect(find.text('افتح التطبيق على جهازك'), findsOneWidget);
    expect(find.text('ثبّت من Google Play'), findsOneWidget);
  });
}
