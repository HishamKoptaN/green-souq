import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/profile_icon_btn.dart';

void main() {
  testWidgets('renders the profile icon button and invokes onTap', (
    tester,
  ) async {
    var tapped = false;
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return MaterialApp(
            home: Scaffold(
              body: ProfileIconButton(onTap: () => tapped = true),
            ),
          );
        },
      ),
    );

    expect(find.byType(ProfileIconButton), findsOneWidget);

    await tester.tap(find.byType(ProfileIconButton));
    await tester.pump();
    expect(tapped, isTrue);
  });
}
