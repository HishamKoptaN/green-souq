import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/posts/present/view/widgets/post/image_comment_item.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: child));
    },
  );
}

double innerRadius(WidgetTester tester) {
  final avatars = tester
      .widgetList<CircleAvatar>(find.byType(CircleAvatar))
      .toList();
  return avatars.last.radius!;
}

void main() {
  testWidgets('first item uses the larger inner radius', (tester) async {
    await tester.pumpWidget(
      wrap(const ImageCommentItem(profileImage: '', isfirst: true)),
    );

    expect(innerRadius(tester), 15);
    expect(find.byIcon(Icons.person_rounded), findsOneWidget);
  });

  testWidgets('later items use the smaller inner radius', (tester) async {
    await tester.pumpWidget(
      wrap(const ImageCommentItem(profileImage: '')),
    );

    expect(innerRadius(tester), 13);
  });
}
