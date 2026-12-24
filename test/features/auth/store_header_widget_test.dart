import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/auth/sign_up/domain/entities/sign_up_req_entity.dart';
import 'package:green/features/auth/sign_up/present/views/types/shop/widgets/store_header_widget.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: child));
    },
  );
}

void main() {
  testWidgets('shows the shop registration copy by default', (tester) async {
    await tester.pumpWidget(wrap(const StoreHeaderWidget()));

    expect(find.text('تسجيل محل أدوية زراعية'), findsOneWidget);
    expect(find.text('B2B'), findsOneWidget);
    expect(find.byIcon(Icons.storefront), findsOneWidget);
  });

  testWidgets('shows the tools merchant copy for that user type', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const StoreHeaderWidget(userType: UserType.agriculturalToolsMerchant),
      ),
    );

    expect(find.text('تسجيل تاجر أدوات زراعية'), findsOneWidget);
    expect(find.textContaining('عرض الأدوات والمستلزمات الزراعية'), findsOneWidget);
  });
}
