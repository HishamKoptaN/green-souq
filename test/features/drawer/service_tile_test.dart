import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/localization/app_localization_setup.dart';
import 'package:green/features/drawer/service_tile.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(
        locale: const Locale('ar'),
        supportedLocales: AppLocalizationSetup.supportedLocales,
        localizationsDelegates: AppLocalizationSetup.localizationDelegates,
        home: Scaffold(body: child),
      );
    },
  );
}

void main() {
  testWidgets('renders icon, title and chevron without badge', (tester) async {
    await tester.pumpWidget(
      wrap(const ServiceTile(icon: Icons.notifications, title: 'الإشعارات')),
    );
    await tester.pump();

    expect(find.text('الإشعارات'), findsOneWidget);
    expect(find.byIcon(Icons.notifications), findsOneWidget);
    expect(find.byIcon(Icons.chevron_right), findsOneWidget);
  });

  testWidgets('shows the badge text when provided', (tester) async {
    await tester.pumpWidget(
      wrap(
        const ServiceTile(
          icon: Icons.shopping_cart,
          title: 'الطلبيات',
          badgeText: 'جديد',
          isSoon: true,
        ),
      ),
    );
    await tester.pump();

    expect(find.text('جديد'), findsOneWidget);
  });

  testWidgets('invokes onTap when pressed', (tester) async {
    var tapped = 0;
    await tester.pumpWidget(
      wrap(
        ServiceTile(
          icon: Icons.settings,
          title: 'الإعدادات',
          onTap: () => tapped++,
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.byType(ServiceTile));
    await tester.pump();
    expect(tapped, 1);
  });
}
