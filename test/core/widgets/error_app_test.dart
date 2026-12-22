import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/widgets/feedback/error_app.dart';

void main() {
  testWidgets('renders the generic error screen', (tester) async {
    await tester.pumpWidget(const ErrorApp());
    await tester.pump();

    expect(find.text('حدث خطأ غير متوقع'), findsOneWidget);
    expect(
      find.text('عذراً، حدث خطأ ما. يرجى إعادة تشغيل التطبيق.'),
      findsOneWidget,
    );
    expect(find.text('إعادة المحاولة'), findsOneWidget);
  });

  testWidgets('shows error details in debug mode', (tester) async {
    final details = FlutterErrorDetails(exception: StateError('boom-details'));
    await tester.pumpWidget(ErrorApp(errorDetails: details));
    await tester.pump();

    expect(find.text('تفاصيل الخطأ (لتطوير فقط):'), findsOneWidget);
    expect(find.textContaining('boom-details'), findsOneWidget);
  });
}
