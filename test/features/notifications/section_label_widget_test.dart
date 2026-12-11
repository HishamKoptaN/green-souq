import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/notifications/present/view/widgets/section_label_widget.dart';

void main() {
  testWidgets('renders the section label', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Center(child: SectionLabelWidget(text: 'اليوم')),
      ),
    );

    expect(find.text('اليوم'), findsOneWidget);
  });
}
