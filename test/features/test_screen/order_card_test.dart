import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/test_screen/widgets/order_card.dart';

void main() {
  testWidgets('renders order details and triggers toast on action', (
    tester,
  ) async {
    String? toast;
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return MaterialApp(
            home: Scaffold(
              body: OrderCard(
                orderId: 'OR-1',
                supplier: 'المورد',
                status: 'مكتمل',
                statusColor: Colors.green,
                statusTextColor: Colors.white,
                details: 'تفاصيل الطلب',
                total: '100',
                actionText: 'عرض',
                onToast: (message) {
                  toast = message;
                },
              ),
            ),
          );
        },
      ),
    );

    expect(find.text('طلبية OR-1'), findsOneWidget);
    expect(find.text('المورد'), findsOneWidget);
    await tester.tap(find.text('عرض'));
    await tester.pump();
    expect(toast, isNotNull);
  });
}
