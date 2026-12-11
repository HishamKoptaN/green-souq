import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/widgets/feedback/custom_empty_widget.dart';

void main() {
  testWidgets('renders title and subtitle', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: CustomEmptyWidget(
              icon: Icon(Icons.notifications_none),
              title: 'لا توجد إشعارات',
              subtitle: 'ستظهر هنا عند وصولك إشعارات جديدة',
            ),
          );
        },
      ),
    );

    expect(find.text('لا توجد إشعارات'), findsOneWidget);
    expect(find.text('ستظهر هنا عند وصولك إشعارات جديدة'), findsOneWidget);
  });
}
