import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/widgets/loading/custom_circular_progress.dart';

void main() {
  testWidgets('renders a circular progress indicator', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(body: CustomCircularProgress()),
          );
        },
      ),
    );

    expect(find.byType(CustomCircularProgress), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
