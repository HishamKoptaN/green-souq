import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/localization/app_localization_setup.dart';
import 'package:green/core/widgets/feedback/custom_error_widg.dart';

Widget wrap(Widget child) {
  return MaterialApp(
    locale: const Locale('ar'),
    supportedLocales: AppLocalizationSetup.supportedLocales,
    localizationsDelegates: AppLocalizationSetup.localizationDelegates,
    home: Scaffold(body: child),
  );
}

void main() {
  testWidgets('renders message, icon and retry button', (tester) async {
    var retried = 0;
    await tester.pumpWidget(
      wrap(
        CustomErrorWidget(
          message: 'حدث خطأ ما',
          onRetry: () => retried++,
        ),
      ),
    );
    await tester.pump();

    expect(find.text('حدث خطأ ما'), findsOneWidget);
    expect(find.byIcon(Icons.error_outline), findsOneWidget);
    expect(find.byType(ElevatedButton), findsOneWidget);

    await tester.tap(find.byType(ElevatedButton));
    expect(retried, 1);
  });

  testWidgets('hides the retry button when disabled', (tester) async {
    await tester.pumpWidget(
      wrap(
        CustomErrorWidget(
          message: 'خطأ',
          onRetry: () {},
          showRetryButton: false,
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(ElevatedButton), findsNothing);
  });

  testWidgets('hides the retry button without a callback', (tester) async {
    await tester.pumpWidget(wrap(const CustomErrorWidget(message: 'خطأ')));
    await tester.pump();

    expect(find.byType(ElevatedButton), findsNothing);
  });

  testWidgets('uses the custom icon and retry text', (tester) async {
    await tester.pumpWidget(
      wrap(
        CustomErrorWidget(
          message: 'خطأ',
          icon: Icons.wifi_off,
          retryText: 'أعد المحاولة',
          onRetry: () {},
        ),
      ),
    );
    await tester.pump();

    expect(find.byIcon(Icons.wifi_off), findsOneWidget);
    expect(find.text('أعد المحاولة'), findsOneWidget);
  });
}
