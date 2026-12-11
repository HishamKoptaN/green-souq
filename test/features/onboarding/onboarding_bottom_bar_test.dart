import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/onboarding/present/views/widgets/onboarding_bottom_bar.dart';

void main() {
  testWidgets('shows next label and calls onNext', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return MaterialApp(
            home: Center(
              child: OnboardingBottomBar(
                count: 3,
                currentIndex: 0,
                onNext: () {
                  tapped = true;
                },
              ),
            ),
          );
        },
      ),
    );

    expect(find.text('التالي'), findsOneWidget);
    await tester.tap(find.text('التالي'));
    await tester.pump();
    expect(tapped, isTrue);
  });

  testWidgets('shows start label on the last slide', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return MaterialApp(
            home: Center(
              child: OnboardingBottomBar(
                count: 3,
                currentIndex: 2,
                onNext: () {},
              ),
            ),
          );
        },
      ),
    );

    expect(find.text('ابدأ'), findsOneWidget);
  });
}
