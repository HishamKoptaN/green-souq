import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/widgets/forms/custom_text_form_header.dart';
import 'package:green/core/widgets/hover_wrapper.dart';

void main() {
  testWidgets('HoverWrapper renders its child with the given cursor', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: HoverWrapper(
            cursor: SystemMouseCursors.basic,
            child: Text('hovered'),
          ),
        ),
      ),
    );

    expect(find.text('hovered'), findsOneWidget);
    final region = tester.widget<MouseRegion>(
      find.descendant(
        of: find.byType(HoverWrapper),
        matching: find.byType(MouseRegion),
      ),
    );
    expect(region.cursor, SystemMouseCursors.basic);
  });

  testWidgets('HoverWrapper defaults to the click cursor', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: HoverWrapper(child: Text('clickable')),
        ),
      ),
    );

    final region = tester.widget<MouseRegion>(
      find.descendant(
        of: find.byType(HoverWrapper),
        matching: find.byType(MouseRegion),
      ),
    );
    expect(region.cursor, SystemMouseCursors.click);
  });

  testWidgets('CustomTextFormHeader shows label and required marker', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CustomTextFormHeader(labelText: 'الاسم'),
        ),
      ),
    );

    expect(find.text('الاسم'), findsOneWidget);
    expect(find.text(' * '), findsOneWidget);
  });

  testWidgets('CustomTextFormHeader hides marker and shows tag', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CustomTextFormHeader(
            labelText: 'الهاتف',
            isRequired: false,
            tag: 'اختياري',
          ),
        ),
      ),
    );

    expect(find.text('الهاتف'), findsOneWidget);
    expect(find.text(' * '), findsNothing);
    expect(find.text('اختياري'), findsOneWidget);
  });

  testWidgets('CustomTextFormHeader renders icon and trailing widgets', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CustomTextFormHeader(
            labelText: 'البريد',
            icon: Icon(Icons.mail_outline),
            trailing: Text('trailing'),
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.mail_outline), findsOneWidget);
    expect(find.text('trailing'), findsOneWidget);
  });
}
