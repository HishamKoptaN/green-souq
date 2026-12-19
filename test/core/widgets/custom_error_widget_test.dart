import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/widgets/feedback/custom_error_widg.dart';

void main() {
  testWidgets('renders error message and retry action', (tester) async {
    var retried = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomErrorWidget(
            message: 'حدث خطأ',
            retryText: 'إعادة المحاولة',
            onRetry: () => retried = true,
          ),
        ),
      ),
    );

    expect(find.text('حدث خطأ'), findsOneWidget);
    expect(find.text('إعادة المحاولة'), findsOneWidget);
    await tester.tap(find.text('إعادة المحاولة'));
    await tester.pump();
    expect(retried, isTrue);
  });

  testWidgets('hides retry button when disabled', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CustomErrorWidget(message: 'خطأ', showRetryButton: false),
        ),
      ),
    );

    expect(find.byType(ElevatedButton), findsNothing);
  });
}
