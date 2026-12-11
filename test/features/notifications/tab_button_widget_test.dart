import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/notifications/present/view/widgets/tab_button_widget.dart';

void main() {
  testWidgets('calls onTap when pressed', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: TabButtonWidget(
              text: 'الكل',
              selected: true,
              onTap: () {
                tapped = true;
              },
            ),
          ),
        ),
      ),
    );

    expect(find.text('الكل'), findsOneWidget);
    await tester.tap(find.text('الكل'));
    await tester.pump();
    expect(tapped, isTrue);
  });
}
