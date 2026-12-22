import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/posts/present/view/widgets/post/report_item.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: child));
    },
  );
}

void main() {
  testWidgets('renders the title and reports its value on tap', (
    tester,
  ) async {
    String? changed;
    await tester.pumpWidget(
      wrap(
        ReportItem(
          pathIcon: 'assets/icons/cart.svg',
          title: 'محتوى غير مناسب',
          value: 'inappropriate',
          groupValue: '',
          onChanged: (value) => changed = value,
        ),
      ),
    );
    await tester.pump();

    expect(find.text('محتوى غير مناسب'), findsOneWidget);

    await tester.tap(find.text('محتوى غير مناسب'));
    expect(changed, 'inappropriate');
  });

  testWidgets('shows the radio as selected when it matches the group', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        ReportItem(
          pathIcon: 'assets/icons/cart.svg',
          title: 'إعلان مزعج',
          value: 'spam',
          groupValue: 'spam',
          onChanged: (_) {},
        ),
      ),
    );
    await tester.pump();

    final radio = tester.widget<Radio<String>>(find.byType(Radio<String>));
    expect(radio.value, 'spam');
  });
}
