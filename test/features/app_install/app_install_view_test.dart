import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/app_install/present/views/app_install_view.dart';

void main() {
  testWidgets('renders the app install view sections', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(home: AppInstallView());
        },
      ),
    );
    await tester.pump();

    expect(find.byType(AppInstallView), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
