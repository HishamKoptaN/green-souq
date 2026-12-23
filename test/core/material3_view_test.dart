import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/material3.dart';

void main() {
  testWidgets('renders the color scheme gallery with names and hex codes', (
    tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(home: Material3View());
        },
      ),
    );
    await tester.pump();

    expect(find.byType(GridView), findsOneWidget);
    expect(find.text('primary'), findsOneWidget);
    expect(find.text('onPrimary'), findsOneWidget);

    final hexFinder = find.textContaining(RegExp(r'^#[0-9A-F]{8}$'));
    expect(hexFinder, findsWidgets);
  });
}
