import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/utils/global_variable.dart';
import 'package:green/core/widgets/coming_soon_modal.dart';
import 'package:green/core/widgets/coming_soon_widget.dart';

void main() {
  testWidgets('opens the coming soon modal', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return MaterialApp(
            navigatorKey: GlobalVariable.navState,
            home: const Scaffold(body: SizedBox()),
          );
        },
      ),
    );

    openComingSoonModal(title: 'ميزة', desc: 'قريبًا');
    await tester.pumpAndSettle();

    expect(find.byType(ComingSoonWidget), findsOneWidget);
    expect(find.text('ميزة'), findsOneWidget);
  });
}
