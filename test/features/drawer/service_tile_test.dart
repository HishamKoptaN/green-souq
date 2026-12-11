import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/drawer/service_tile.dart';

void main() {
  testWidgets('renders title and calls onTap', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return MaterialApp(
            home: Scaffold(
              body: ServiceTile(
                icon: Icons.eco,
                title: 'المنتجات',
                badgeText: 'قريبا',
                onTap: () {
                  tapped = true;
                },
              ),
            ),
          );
        },
      ),
    );

    expect(find.text('المنتجات'), findsOneWidget);
    await tester.tap(find.text('المنتجات'));
    await tester.pump();
    expect(tapped, isTrue);
  });
}
