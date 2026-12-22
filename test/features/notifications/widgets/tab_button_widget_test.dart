import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/notifications/present/view/widgets/tab_button_widget.dart';

Widget wrap(Widget child) {
  return MaterialApp(home: Scaffold(body: child));
}

Color? containerColor(WidgetTester tester) {
  final container = tester.widget<Container>(
    find.descendant(
      of: find.byType(TabButtonWidget),
      matching: find.byType(Container),
    ),
  );
  return (container.decoration as BoxDecoration?)?.color;
}

void main() {
  testWidgets('selected tab uses the surface color', (tester) async {
    await tester.pumpWidget(
      wrap(TabButtonWidget(text: 'جديد', selected: true, onTap: () {})),
    );
    await tester.pump();

    expect(find.text('جديد'), findsOneWidget);
    final context = tester.element(find.byType(TabButtonWidget));
    expect(containerColor(tester), Theme.of(context).colorScheme.surface);
  });

  testWidgets('unselected tab is transparent', (tester) async {
    await tester.pumpWidget(
      wrap(TabButtonWidget(text: 'الكل', selected: false, onTap: () {})),
    );
    await tester.pump();

    expect(containerColor(tester)!.a, 0);
  });

  testWidgets('invokes onTap when pressed', (tester) async {
    var tapped = 0;
    await tester.pumpWidget(
      wrap(TabButtonWidget(text: 'جديد', selected: true, onTap: () => tapped++)),
    );
    await tester.pump();

    await tester.tap(find.byType(TabButtonWidget));
    expect(tapped, 1);
  });
}
