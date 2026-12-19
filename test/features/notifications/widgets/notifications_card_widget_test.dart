import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/notifications/domain/entities/notification_entity.dart';
import 'package:green/features/notifications/present/view/widgets/notifications_card_widget.dart';

void main() {
  testWidgets('renders notification rows', (tester) async {
    const items = [
      NotificationEntity(
        id: '1',
        title: 'تنبيه',
        body: 'نص الإشعار',
        createdAt: '2026-01-01',
      ),
    ];

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(body: NotificationsCardWidget(items: items)),
          );
        },
      ),
    );

    expect(find.text('تنبيه'), findsOneWidget);
    expect(find.text('نص الإشعار'), findsOneWidget);
  });
}
