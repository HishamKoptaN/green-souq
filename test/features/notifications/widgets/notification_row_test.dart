import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/notifications/domain/entities/notification_entity.dart';
import 'package:green/features/notifications/present/view/widgets/notification_row.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: child));
    },
  );
}

void main() {
  testWidgets('renders title, body and date', (tester) async {
    await tester.pumpWidget(
      wrap(
        const NotificationRow(
          item: NotificationEntity(
            id: '1',
            title: 'طلب جديد',
            body: 'لديك طلب جديد',
            createdAt: 'اليوم',
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('طلب جديد'), findsOneWidget);
    expect(find.text('لديك طلب جديد'), findsOneWidget);
    expect(find.text('اليوم'), findsOneWidget);
  });

  testWidgets('uses a bold title for unread notifications', (tester) async {
    await tester.pumpWidget(
      wrap(
        const NotificationRow(
          item: NotificationEntity(
            id: '1',
            title: 'غير مقروء',
            body: 'نص',
            createdAt: 'اليوم',
          ),
        ),
      ),
    );
    await tester.pump();

    final text = tester.widget<Text>(find.text('غير مقروء'));
    expect(text.style?.fontWeight, FontWeight.bold);
  });

  testWidgets('invokes onTap when pressed', (tester) async {
    var tapped = 0;
    await tester.pumpWidget(
      wrap(
        NotificationRow(
          item: const NotificationEntity(
            id: '1',
            title: 'عنوان',
            body: 'نص',
            createdAt: 'اليوم',
          ),
          onTap: () => tapped++,
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.byType(NotificationRow));
    expect(tapped, 1);
  });
}
