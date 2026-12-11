import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/auth/auth_choice/present/views/widgets/build_option_card.dart';

void main() {
  testWidgets('calls onTap when the option is tapped', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return MaterialApp(
            home: Scaffold(
              body: OptionWidget(
                title: 'مزارع',
                badgeText: 'زراعة',
                subtitle: 'عرض المحاصيل',
                icon: Icons.nature_people,
                isSelected: true,
                onTap: () {
                  tapped = true;
                },
              ),
            ),
          );
        },
      ),
    );

    expect(find.text('مزارع'), findsOneWidget);
    await tester.tap(find.text('مزارع'));
    await tester.pump();
    expect(tapped, isTrue);
  });
}
