import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/products/present/view/widgets/add_product_dialog.dart';

void main() {
  testWidgets('renders the add product fields and actions', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(body: Center(child: AddProductDialog())),
          );
        },
      ),
    );

    expect(find.text('إضافة منتج'), findsOneWidget);
    expect(find.text('اسم المنتج'), findsOneWidget);
    expect(find.text('التفاصيل (اختياري)'), findsOneWidget);
    expect(find.text('إلغاء'), findsOneWidget);
    expect(find.text('حفظ'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
