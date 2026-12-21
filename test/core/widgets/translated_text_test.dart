import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/widgets/forms/translated_text.dart';

void main() {
  testWidgets('renders the original text before localization resolves', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: TrText('نص عربي'))),
    );

    expect(find.text('نص عربي'), findsOneWidget);
  });

  testWidgets('applies style, alignment and overflow options', (tester) async {
    const style = TextStyle(fontSize: 18);
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: TrText(
            'نص منسق',
            style: style,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );

    final text = tester.widget<Text>(find.text('نص منسق'));
    expect(text.style, style);
    expect(text.textAlign, TextAlign.center);
    expect(text.maxLines, 2);
    expect(text.overflow, TextOverflow.ellipsis);
  });
}
