import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/widgets/feedback/app_snackbar.dart';

void main() {
  testWidgets('shows a success snackbar with title and message', (
    tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return MaterialApp(
            home: Scaffold(
              body: Builder(
                builder: (context) {
                  return TextButton(
                    onPressed: () {
                      context.showSuccessSnackBar(
                        title: 'تم الحفظ',
                        message: 'بياناتك محدثة',
                      );
                    },
                    child: const Text('اظهار'),
                  );
                },
              ),
            ),
          );
        },
      ),
    );

    await tester.tap(find.text('اظهار'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('تم الحفظ'), findsOneWidget);
    expect(find.text('بياناتك محدثة'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle_rounded), findsOneWidget);
  });

  testWidgets('shows an error snackbar with the error icon', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return MaterialApp(
            home: Scaffold(
              body: Builder(
                builder: (context) {
                  return TextButton(
                    onPressed: () {
                      context.showErrorSnackBar(title: 'فشل الرفع');
                    },
                    child: const Text('اظهار'),
                  );
                },
              ),
            ),
          );
        },
      ),
    );

    await tester.tap(find.text('اظهار'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('فشل الرفع'), findsOneWidget);
    expect(find.byIcon(Icons.error_outline_rounded), findsOneWidget);
  });
}
