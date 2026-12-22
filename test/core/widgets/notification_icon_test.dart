import 'package:badges/badges.dart' as badges;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/widgets/navigation/notification_icon.dart';
import 'package:green/features/notifications/present/view/notifications_view.dart';

Widget wrap() {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(
        home: const Scaffold(body: NotificationIcon()),
        routes: {
          NotificationsView.routeName: (_) =>
              const Scaffold(body: Text('صفحة الإشعارات')),
        },
      );
    },
  );
}

void main() {
  testWidgets('renders the icon without a badge when count is zero', (
    tester,
  ) async {
    await tester.pumpWidget(wrap());
    await tester.pump();

    expect(find.byIcon(Icons.notifications_outlined), findsOneWidget);
    final badge = tester.widget<badges.Badge>(find.byType(badges.Badge));
    expect(badge.showBadge, isFalse);

    // التخلص من المؤقت الدوري.
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('keeps the badge hidden after stream ticks', (tester) async {
    await tester.pumpWidget(wrap());
    await tester.pump(const Duration(seconds: 6));

    final badge = tester.widget<badges.Badge>(find.byType(badges.Badge));
    expect(badge.showBadge, isFalse);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('opens notifications page on tap', (tester) async {
    await tester.pumpWidget(wrap());
    await tester.pump();

    await tester.tap(find.byIcon(Icons.notifications_outlined));
    await tester.pumpAndSettle();

    expect(find.text('صفحة الإشعارات'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });
}
