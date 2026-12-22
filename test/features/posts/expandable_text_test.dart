import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/posts/present/view/widgets/post/expandable_text.dart';

Widget wrap(Widget child) {
  return MaterialApp(home: Scaffold(body: child));
}

void main() {
  testWidgets('shows short text fully without the expand button', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(const ExpandableText(text: 'نص قصير')));

    expect(find.text('نص قصير'), findsOneWidget);
    expect(find.text('قراءة المزيد'), findsNothing);
  });

  testWidgets('collapses long text and expands on demand', (tester) async {
    final longText = List.filled(30, 'كلمة طويلة في منشور').join(' ');
    await tester.pumpWidget(wrap(ExpandableText(text: longText)));
    await tester.pumpAndSettle();

    expect(find.text('قراءة المزيد'), findsOneWidget);
    expect(find.text(longText), findsNothing);

    await tester.tap(find.text('قراءة المزيد'));
    await tester.pumpAndSettle();

    expect(find.text('إظهار أقل'), findsOneWidget);
    expect(find.text(longText), findsOneWidget);

    await tester.tap(find.text('إظهار أقل'));
    await tester.pumpAndSettle();

    expect(find.text('قراءة المزيد'), findsOneWidget);
    expect(find.text(longText), findsNothing);
  });
}
