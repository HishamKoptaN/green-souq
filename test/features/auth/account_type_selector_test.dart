import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/auth/auth_choice/present/views/widgets/account_type_selector_widget.dart';
import 'package:green/features/auth/sign_up/domain/entities/sign_up_req_entity.dart';

void main() {
  testWidgets('renders all account types and reports selection', (
    tester,
  ) async {
    UserType? selected;
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(
                child: AccountTypeSelectorWidget(
                  selectedType: UserType.farmer,
                  onChanged: (type) {
                    selected = type;
                  },
                ),
              ),
            ),
          );
        },
      ),
    );

    expect(find.text('محل أدوية زراعية'), findsOneWidget);
    expect(find.text('باحث عن عمل'), findsOneWidget);
    expect(find.text('مزارع / صاحب مزرعة'), findsOneWidget);

    await tester.tap(find.text('باحث عن عمل'));
    await tester.pump();
    expect(selected, UserType.jobSeeker);
  });
}
