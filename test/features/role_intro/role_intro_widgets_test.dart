import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/role_intro/domain/entities/role_intro_benefit.dart';
import 'package:green/features/role_intro/domain/entities/role_intro_slide.dart';
import 'package:green/features/role_intro/present/views/widgets/role_intro_benefit_card.dart';
import 'package:green/features/role_intro/present/views/widgets/role_intro_header.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: SingleChildScrollView(child: child)));
    },
  );
}

void main() {
  testWidgets('renders a role intro benefit card', (tester) async {
    const benefit = RoleIntroBenefit(
      icon: RoleIntroIcon.store,
      title: 'متجر خاص',
      body: 'إدارة منتجاتك',
    );

    await tester.pumpWidget(wrap(const RoleIntroBenefitCard(benefit: benefit)));

    expect(find.text('متجر خاص'), findsOneWidget);
    expect(find.text('إدارة منتجاتك'), findsOneWidget);
  });

  testWidgets('renders the role intro header', (tester) async {
    const slide = RoleIntroSlide(
      badge: 'للمزارعين',
      title: 'أهلاً بك',
      description: 'منصة السوق الأخضر',
    );

    await tester.pumpWidget(wrap(const RoleIntroHeader(slide: slide)));

    expect(find.text('للمزارعين'), findsOneWidget);
    expect(find.text('أهلاً بك'), findsOneWidget);
    expect(find.text('منصة السوق الأخضر'), findsOneWidget);
  });
}
