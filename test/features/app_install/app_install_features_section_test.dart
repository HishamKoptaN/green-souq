import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/app_install/present/views/widgets/features/app_install_features_section.dart';

void main() {
  testWidgets('renders feature section title and cards', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(child: AppInstallFeaturesSection()),
            ),
          );
        },
      ),
    );

    expect(find.byType(AppInstallFeaturesSection), findsOneWidget);
    expect(find.textContaining('مزايا'), findsOneWidget);
  });
}
