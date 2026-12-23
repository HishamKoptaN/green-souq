import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/auth/sign_up/present/views/types/shop/widgets/activity_chips_field.dart';

void main() {
  testWidgets('renders all activity chips unselected by default', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ActivityChipsField(
            selectedActivities: const [],
            onActivitySelected: (_) {},
          ),
        ),
      ),
    );

    expect(find.byType(FilterChip), findsNWidgets(5));
    expect(find.text('بذور وتقاوي معتمدة'), findsOneWidget);

    final chip = tester.widget<FilterChip>(
      find.byKey(const Key('activity_chip_بذور وتقاوي معتمدة')),
    );
    expect(chip.selected, isFalse);
  });

  testWidgets('marks the selected activities', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ActivityChipsField(
            selectedActivities: const ['أسمدة ومغذيات ورقية'],
            onActivitySelected: (_) {},
          ),
        ),
      ),
    );

    final selected = tester.widget<FilterChip>(
      find.byKey(const Key('activity_chip_أسمدة ومغذيات ورقية')),
    );
    final other = tester.widget<FilterChip>(
      find.byKey(const Key('activity_chip_بذور وتقاوي معتمدة')),
    );
    expect(selected.selected, isTrue);
    expect(other.selected, isFalse);
  });

  testWidgets('reports the tapped activity', (tester) async {
    final picked = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ActivityChipsField(
            selectedActivities: const [],
            onActivitySelected: picked.add,
          ),
        ),
      ),
    );

    await tester.tap(find.text('شتلات وبيوت محمية'));
    await tester.pump();

    expect(picked, ['شتلات وبيوت محمية']);
  });
}
