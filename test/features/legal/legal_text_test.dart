import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/legal/present/views/widgets/legal_text.dart';

void main() {
  testWidgets('renders legal header, lead and section title', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              LegalHeader('الشروط والأحكام'),
              LegalLead('مقدمة'),
              LegalSectionTitle('قسم'),
            ],
          ),
        ),
      ),
    );

    expect(find.text('الشروط والأحكام'), findsOneWidget);
    expect(find.text('مقدمة'), findsOneWidget);
    expect(find.text('قسم'), findsOneWidget);
  });
}
