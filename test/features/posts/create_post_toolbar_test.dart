import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/posts/domain/entities/create_post_entity.dart';
import 'package:green/features/posts/posts/present/view/widgets/create_post_widgets/toolbar/create_post_toolbar.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(
        home: Scaffold(body: SingleChildScrollView(child: child)),
      );
    },
  );
}

void main() {
  testWidgets('renders media toolbar actions without overflow', (tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      _wrap(CreatePostToolbar(createPost: const CreatePostEntity())),
    );
    await tester.pump();

    expect(find.text('إضافة صور'), findsOneWidget);
    expect(find.text('فيديو'), findsOneWidget);
    expect(find.text('MP4 حتى عشر دقائق'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
