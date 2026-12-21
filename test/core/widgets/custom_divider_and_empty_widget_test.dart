import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/widgets/custom_divider.dart';
import 'package:green/core/widgets/feedback/custom_empty_widget.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: child));
    },
  );
}

void main() {
  testWidgets('CustomDivider renders a divider', (tester) async {
    await tester.pumpWidget(wrap(const CustomDivider()));

    expect(find.byType(CustomDivider), findsOneWidget);
    expect(find.byType(Divider), findsOneWidget);
  });

  testWidgets('CustomEmptyWidget renders icon, title and subtitle', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const CustomEmptyWidget(
          icon: Icon(Icons.inbox_outlined),
          title: 'لا توجد بيانات',
          subtitle: 'أضف أول عنصر للبدء.',
        ),
      ),
    );

    expect(find.byIcon(Icons.inbox_outlined), findsOneWidget);
    expect(find.text('لا توجد بيانات'), findsOneWidget);
    expect(find.text('أضف أول عنصر للبدء.'), findsOneWidget);
  });
}
