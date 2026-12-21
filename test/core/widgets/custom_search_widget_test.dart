import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/widgets/forms/custom_search_widget.dart';

void main() {
  testWidgets('shows the hint and reports changes after the debounce', (
    tester,
  ) async {
    final changes = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomSearchWidget(
            hintText: 'ابحث هنا',
            onChanged: changes.add,
          ),
        ),
      ),
    );

    expect(find.text('ابحث هنا'), findsOneWidget);
    expect(find.byIcon(Icons.search), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), 'منتج');
    await tester.pump(const Duration(milliseconds: 300));
    expect(changes, isEmpty);

    await tester.pump(const Duration(milliseconds: 300));
    expect(changes, ['منتج']);
  });

  testWidgets('clear button resets the field and notifies', (tester) async {
    final changes = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomSearchWidget(
            hintText: 'ابحث',
            initialValue: 'نص',
            onChanged: changes.add,
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.clear), findsOneWidget);

    await tester.tap(find.byIcon(Icons.clear));
    await tester.pump();

    expect(changes, ['']);
    expect(find.byIcon(Icons.clear), findsNothing);
    expect(
      tester.widget<TextFormField>(find.byType(TextFormField)).controller?.text,
      isEmpty,
    );
  });
}
