import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/sales_engineers/domain/entities/sales_engineer_entity.dart';
import 'package:green/features/sales_engineers/present/view/widgets/engineer_card/engineer_info.dart';

void main() {
  testWidgets('renders the engineer name and phone', (tester) async {
    const engineer = SalesEngineerEntity(
      id: '1',
      name: 'مهندس الواحة',
      phone: '0123456789',
      email: 'eng@example.com',
    );

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(body: EngineerInfo(salesEngineer: engineer)),
          );
        },
      ),
    );

    expect(find.text('مهندس الواحة'), findsOneWidget);
  });
}
