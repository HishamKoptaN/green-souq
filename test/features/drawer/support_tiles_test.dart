import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/drawer/widgets/support/support_tiles.dart';

void main() {
  testWidgets('renders complaints and suggestions tiles', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(home: Scaffold(body: SupportTiles()));
        },
      ),
    );

    expect(find.text('الشكاوى'), findsOneWidget);
    expect(find.text('المقترحات'), findsOneWidget);
    expect(find.byIcon(Icons.feedback_outlined), findsOneWidget);
    expect(find.byIcon(Icons.lightbulb_outline), findsOneWidget);
  });
}
