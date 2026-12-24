import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/role_intro/domain/entities/role_intro_benefit.dart';
import 'package:green/features/role_intro/present/views/widgets/role_intro_benefit_card.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) => MaterialApp(home: Scaffold(body: child)),
  );
}

void main() {
  testWidgets('renders benefit title body and mapped icon', (tester) async {
    const benefit = RoleIntroBenefit(
      icon: RoleIntroIcon.store,
      title: 'إدارة المتجر',
      body: 'اعرض منتجاتك بسهولة',
    );

    await tester.pumpWidget(wrap(const RoleIntroBenefitCard(benefit: benefit)));

    expect(find.text('إدارة المتجر'), findsOneWidget);
    expect(find.text('اعرض منتجاتك بسهولة'), findsOneWidget);
    expect(find.byType(Card), findsOneWidget);
  });
}
