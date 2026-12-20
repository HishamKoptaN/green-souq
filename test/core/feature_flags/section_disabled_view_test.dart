import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/feature_flags/section_disabled_view.dart';

void main() {
  testWidgets('renders the disabled section message', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: SectionDisabledView()),
    );

    expect(find.text('القسم غير متاح'), findsOneWidget);
    expect(find.textContaining('موقوف مؤقتًا'), findsOneWidget);
    expect(find.byIcon(Icons.construction_outlined), findsOneWidget);
  });
}
