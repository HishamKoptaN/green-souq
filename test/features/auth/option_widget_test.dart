import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/auth/auth_choice/present/views/widgets/build_option_card.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: child));
    },
  );
}

void main() {
  testWidgets('renders the option content', (tester) async {
    await tester.pumpWidget(
      wrap(
        OptionWidget(
          title: 'مزارع',
          badgeText: 'مجاني',
          subtitle: 'بع إنتاجك مباشرة',
          icon: Icons.agriculture,
          isSelected: false,
          onTap: () {},
        ),
      ),
    );

    expect(find.text('مزارع'), findsOneWidget);
    expect(find.text('مجاني'), findsOneWidget);
    expect(find.text('بع إنتاجك مباشرة'), findsOneWidget);
    expect(find.byIcon(Icons.agriculture), findsOneWidget);
    expect(find.byIcon(Icons.check), findsNothing);
  });

  testWidgets('shows a check when selected', (tester) async {
    await tester.pumpWidget(
      wrap(
        OptionWidget(
          title: 'تاجر',
          badgeText: 'مدفوع',
          subtitle: 'وصلات زراعية',
          icon: Icons.store,
          isSelected: true,
          onTap: () {},
        ),
      ),
    );

    expect(find.byIcon(Icons.check), findsOneWidget);
  });

  testWidgets('invokes onTap when pressed', (tester) async {
    var tapped = 0;
    await tester.pumpWidget(
      wrap(
        OptionWidget(
          title: 'مهندس',
          badgeText: 'موثق',
          subtitle: 'استشارات',
          icon: Icons.person,
          isSelected: false,
          onTap: () => tapped++,
        ),
      ),
    );

    await tester.tap(find.text('مهندس'));
    expect(tapped, 1);
  });
}
