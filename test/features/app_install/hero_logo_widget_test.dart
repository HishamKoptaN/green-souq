import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/app_install/present/views/widgets/hero/hero_logo_widget.dart';

void main() {
  testWidgets('renders the hero logo image', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(home: Scaffold(body: HeroLogoWidget()));
        },
      ),
    );

    expect(find.byType(Image), findsOneWidget);
  });
}
