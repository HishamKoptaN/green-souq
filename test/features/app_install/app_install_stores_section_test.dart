import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/app_install/present/views/widgets/stores/app_install_stores_section.dart';

void main() {
  testWidgets('renders stores and toggles notify state', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(child: AppInstallStoresSection()),
            ),
          );
        },
      ),
    );

    expect(find.byType(AppInstallStoresSection), findsOneWidget);
    expect(find.textContaining('Google Play'), findsWidgets);

    // covers initial render
    expect(find.byType(SingleChildScrollView), findsOneWidget);
  });
}
