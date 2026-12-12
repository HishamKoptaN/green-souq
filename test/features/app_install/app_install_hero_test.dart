import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/app_install/present/views/widgets/hero/app_install_hero_section.dart';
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
  testWidgets('renders the hero title and download button', (tester) async {
    await tester.pumpWidget(_wrap(const AppInstallHeroSection()));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('السوق الأخضر - Green Souq'), findsOneWidget);
    expect(find.byType(ElevatedButton), findsOneWidget);
  });
}
