import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/posts/present/view/widgets/post/mention_text.dart';

void main() {
  testWidgets('renders plain text without mentions', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: MentionText(text: 'نص عادي بدون منشن')),
      ),
    );

    expect(find.text('نص عادي بدون منشن'), findsOneWidget);
  });

  testWidgets('highlights mentions as styled spans', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: MentionText(text: 'شكرًا @farmer1 على المساعدة')),
      ),
    );

    final richTextFinder = find.descendant(
      of: find.byType(MentionText),
      matching: find.byType(RichText),
    );
    final richText = tester.widget<RichText>(richTextFinder);
    final span = richText.text as TextSpan;
    expect(span.toPlainText(), 'شكرًا @farmer1 على المساعدة');

    final leaves = <TextSpan>[];
    void collect(InlineSpan node) {
      if (node is TextSpan) {
        if (node.text != null) leaves.add(node);
        node.children?.forEach(collect);
      }
    }

    collect(span);
    final mentionSpan = leaves.firstWhere(
      (child) => child.text == '@farmer1',
    );
    final theme = tester.element(richTextFinder);
    expect(
      mentionSpan.style?.color,
      Theme.of(theme).colorScheme.primary,
    );
    expect(mentionSpan.style?.fontWeight, FontWeight.bold);
  });
}
