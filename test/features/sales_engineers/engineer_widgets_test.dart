import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/sales_engineers/domain/entities/sales_engineer_entity.dart';
import 'package:green/features/sales_engineers/present/view/widgets/engineer_card/engineer_avatar.dart';
import 'package:green/features/sales_engineers/present/view/widgets/sales_engineers_banner.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: SingleChildScrollView(child: child)));
    },
  );
}

void main() {
  testWidgets('renders a user icon when avatar is missing', (tester) async {
    const engineer = SalesEngineerEntity(id: '1', name: 'مهندس الواحة');

    await tester.pumpWidget(wrap(const EngineerAvatar(salesEngineer: engineer)));

    // لا أيقونة صورة، بل أيقونة مستخدم عند غياب الصورة.
    expect(find.byIcon(Icons.person_rounded), findsWidgets);
    expect(find.byIcon(Icons.image), findsNothing);
    expect(find.text('مه'), findsNothing);
  });

  testWidgets('renders the network banner stats', (tester) async {
    await tester.pumpWidget(
      wrap(
        const NetworkBannerCard(
          activeEngineersCount: 24,
          coveragePercentage: '90%',
        ),
      ),
    );

    expect(find.text('24 مهندس نشط الآن'), findsOneWidget);
    expect(find.text('تغطية 90% للمراكز'), findsOneWidget);
  });
}
