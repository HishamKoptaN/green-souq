import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/scaffold_with_nav_bar.dart';

void main() {
  testWidgets('calls onTap when the notification icon is tapped', (
    tester,
  ) async {
    var tapped = false;
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return MaterialApp(
            home: Scaffold(
              body: NotificationIconButtonNorm(
                hasUnread: true,
                onTap: () {
                  tapped = true;
                },
              ),
            ),
          );
        },
      ),
    );

    await tester.tap(find.byType(NotificationIconButtonNorm));
    await tester.pump();
    expect(tapped, isTrue);
  });
}
