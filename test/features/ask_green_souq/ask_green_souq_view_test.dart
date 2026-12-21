import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/localization/app_localization_setup.dart';
import 'package:green/features/ask_green_souq/present/views/ask_green_souq_view.dart';

void main() {
  testWidgets('renders the assistant greeting and input', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return MaterialApp(
            locale: const Locale('ar'),
            supportedLocales: AppLocalizationSetup.supportedLocales,
            localizationsDelegates:
                AppLocalizationSetup.localizationDelegates,
            home: const AskGreenSouqView(),
          );
        },
      ),
    );
    await tester.pump();

    expect(find.text('اسأل السوق الأخضر'), findsOneWidget);
    expect(find.textContaining('أهلاً بك في اسأل السوق الأخضر'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
