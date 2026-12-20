import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/suggestions/domain/entities/suggestion_entity.dart';
import 'package:green/features/suggestions/present/screens/widgets/suggestions_list_widget.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: child));
    },
  );
}

void main() {
  testWidgets('shows the empty message when there are no suggestions', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(const SuggestionsListWidget(suggestions: [])),
    );

    expect(find.text('لا توجد مقترحات حتى الآن'), findsOneWidget);
  });

  testWidgets('renders suggestion title and description', (tester) async {
    final suggestions = [
      SuggestionEntity(
        id: '1',
        title: 'إضافة تصفية حسب السعر',
        description: 'يساعد على إيجاد المنتجات بسرعة',
        createdAt: DateTime(2026, 1, 15),
      ),
    ];

    await tester.pumpWidget(
      wrap(SuggestionsListWidget(suggestions: suggestions)),
    );

    expect(find.text('إضافة تصفية حسب السعر'), findsOneWidget);
    expect(find.text('يساعد على إيجاد المنتجات بسرعة'), findsOneWidget);
  });

  test('hasChanges compares trimmed title and description', () {
    final suggestion = SuggestionEntity(
      id: '1',
      title: 'عنوان',
      description: 'وصف',
      createdAt: DateTime(2026),
    );

    expect(
      suggestion.hasChanges(newTitle: 'عنوان', newDescription: ' وصف '),
      isFalse,
    );
    expect(
      suggestion.hasChanges(newTitle: 'جديد', newDescription: 'وصف'),
      isTrue,
    );
  });
}
