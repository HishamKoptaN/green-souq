import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/widgets/coming_soon_widget.dart';

void main() {
  testWidgets('renders the coming soon title and description', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(
              body: ComingSoonWidget(title: 'مؤشر الأسعار', desc: 'قريباً جداً'),
            ),
          );
        },
      ),
    );

    expect(find.text('مؤشر الأسعار'), findsOneWidget);
    expect(find.text('قريباً جداً'), findsOneWidget);
  });
}
