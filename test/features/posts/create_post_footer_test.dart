import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/posts/present/view/widgets/create_post_widgets/footer/green_create_post_footer.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: child));
    },
  );
}

void main() {
  testWidgets('shows progress and disables the button while loading', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(const GreenCreatePostFooter(isLoading: true)),
    );

    expect(find.text('جارٍ النشر والمزامنة...'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(button.onPressed, isNull);
  });

  testWidgets('shows the send action when idle', (tester) async {
    await tester.pumpWidget(
      wrap(const GreenCreatePostFooter(isLoading: false)),
    );

    expect(find.text('نشر المنشور الآن'), findsOneWidget);
    expect(find.byIcon(Icons.send), findsOneWidget);
    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(button.onPressed, isNotNull);
  });
}
