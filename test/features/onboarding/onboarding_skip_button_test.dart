import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/onboarding/present/views/widgets/onboarding_skip_button.dart';

void main() {
  testWidgets('shows skip label and triggers callback', (tester) async {
    var skipped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: OnboardingSkipButton(onSkip: () => skipped = true),
        ),
      ),
    );

    expect(find.text('تخطي'), findsOneWidget);
    await tester.tap(find.byType(TextButton));
    await tester.pump();

    expect(skipped, isTrue);
  });
}
