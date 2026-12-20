import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/drawer/widgets/drawer_pull_bar.dart';

void main() {
  testWidgets('renders the drawer pull bar', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(body: DrawerPullBar()),
          );
        },
      ),
    );

    expect(find.byType(DrawerPullBar), findsOneWidget);
    expect(find.byType(Container), findsWidgets);
  });
}
