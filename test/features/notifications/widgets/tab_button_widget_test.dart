import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/notifications/present/view/widgets/tab_button_widget.dart';

void main() {
  testWidgets('renders tab text and triggers tap', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return MaterialApp(
            home: Scaffold(
              body: TabButtonWidget(
                text: 'الكل',
                selected: true,
                onTap: () => tapped = true,
              ),
            ),
          );
        },
      ),
    );

    expect(find.text('الكل'), findsOneWidget);
    await tester.tap(find.text('الكل'));
    await tester.pump();
    expect(tapped, isTrue);
  });
}
