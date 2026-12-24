import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/auth/auth_choice/present/views/widgets/account_type_selector_widget.dart';
import 'package:green/features/auth/auth_choice/present/views/widgets/build_option_card.dart';
import 'package:green/features/auth/sign_up/domain/entities/sign_up_req_entity.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: SingleChildScrollView(child: child)));
    },
  );
}

void main() {
  testWidgets('OptionWidget shows selected state and handles tap', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      wrap(
        OptionWidget(
          title: 'مزارع',
          badgeText: 'زراعة',
          subtitle: 'وصف',
          icon: Icons.eco,
          isSelected: true,
          onTap: () => tapped = true,
        ),
      ),
    );

    expect(find.text('مزارع'), findsOneWidget);
    expect(find.text('زراعة'), findsOneWidget);
    expect(find.byIcon(Icons.check), findsOneWidget);

    await tester.tap(find.byType(OptionWidget));
    await tester.pump();
    expect(tapped, isTrue);
  });

  testWidgets('AccountTypeSelectorWidget renders items and reports selection', (
    tester,
  ) async {
    UserType? selected;
    await tester.pumpWidget(
      wrap(
        AccountTypeSelectorWidget(
          selectedType: UserType.shop,
          onChanged: (type) => selected = type,
        ),
      ),
    );

    expect(find.byType(OptionWidget), findsNWidgets(AccountTypeItem.values.length));
    expect(find.text('محل أدوية زراعية'), findsOneWidget);
    expect(find.text('مهندس ميكنة زراعية'), findsOneWidget);

    await tester.tap(find.text('مزارع / صاحب مزرعة'));
    await tester.pump();

    expect(selected, UserType.farmer);
  });
}
