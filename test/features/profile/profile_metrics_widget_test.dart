import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/profile/present/views/edited_profile/widgets/profile_metrics_widget.dart';

void main() {
  testWidgets('renders posts and followers counts', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(
              body: ProfileMetricsWidget(postsCount: 12, followersCount: 340),
            ),
          );
        },
      ),
    );

    expect(find.text('12'), findsOneWidget);
    expect(find.text('340'), findsOneWidget);
    expect(find.text('المنشورات'), findsOneWidget);
    expect(find.text('المتابعون'), findsOneWidget);
  });
}
