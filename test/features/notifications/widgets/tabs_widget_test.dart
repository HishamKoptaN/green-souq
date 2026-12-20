import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/notifications/present/view/widgets/tabs_widget.dart';

void main() {
  testWidgets('renders both tabs and reports selection changes', (
    tester,
  ) async {
    var selected = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) {
              return TabsWidget(
                selectedIndex: selected,
                onChanged: (index) => setState(() => selected = index),
              );
            },
          ),
        ),
      ),
    );

    expect(find.text('جديد'), findsOneWidget);
    expect(find.text('الكل'), findsOneWidget);

    await tester.tap(find.text('الكل'));
    await tester.pump();
    expect(selected, 1);

    await tester.tap(find.text('جديد'));
    await tester.pump();
    expect(selected, 0);
  });
}
