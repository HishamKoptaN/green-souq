import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/auth/sign_up/present/views/widgets/terms_acceptance_widget.dart';

Widget wrap(Widget child) {
  return MaterialApp(home: Scaffold(body: child));
}

void main() {
  testWidgets('renders terms links and unchecked checkbox', (tester) async {
    await tester.pumpWidget(
      wrap(TermsAcceptanceWidget(accepted: false, onChanged: (_) {})),
    );

    expect(find.text('أوافق على '), findsOneWidget);
    expect(find.text('الشروط والأحكام'), findsOneWidget);
    expect(find.text('سياسة الخصوصية'), findsOneWidget);
    final checkbox = tester.widget<Checkbox>(find.byType(Checkbox));
    expect(checkbox.value, isFalse);
  });

  testWidgets('reflects the accepted state', (tester) async {
    await tester.pumpWidget(
      wrap(TermsAcceptanceWidget(accepted: true, onChanged: (_) {})),
    );

    final checkbox = tester.widget<Checkbox>(find.byType(Checkbox));
    expect(checkbox.value, isTrue);
  });

  testWidgets('reports checkbox changes', (tester) async {
    final changes = <bool>[];
    await tester.pumpWidget(
      wrap(TermsAcceptanceWidget(accepted: false, onChanged: changes.add)),
    );

    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    expect(changes, [true]);
  });
}
