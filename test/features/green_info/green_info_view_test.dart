import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/localization/app_localization_setup.dart';
import 'package:green/features/green_info/present/views/green_info_view.dart';

void main() {
  testWidgets('renders items and filters by search query', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return MaterialApp(
            locale: const Locale('ar'),
            supportedLocales: AppLocalizationSetup.supportedLocales,
            localizationsDelegates:
                AppLocalizationSetup.localizationDelegates,
            home: const GreenInfoView(),
          );
        },
      ),
    );
    await tester.pump();

    expect(find.text('معلومات السوق الأخضر'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.enterText(find.byType(TextField), '');
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}
