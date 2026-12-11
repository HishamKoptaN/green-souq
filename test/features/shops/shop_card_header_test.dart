import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/shops/domain/entities/shop_entity.dart';
import 'package:green/features/shops/present/view/widgets/card/shop_card_header.dart';

void main() {
  testWidgets('renders the shop name', (tester) async {
    const shop = ShopEntity(
      id: '1',
      name: 'متجر الواحة',
      ratingAverage: 4.5,
      ratingsCount: 12,
    );

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(body: ShopCardHeader(shop: shop)),
          );
        },
      ),
    );

    expect(find.text('متجر الواحة'), findsOneWidget);
  });
}
