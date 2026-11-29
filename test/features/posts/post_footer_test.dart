import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/posts/domain/entities/posts_res_entity.dart';
import 'package:green/features/posts/posts/present/view/widgets/post/post_footer.dart';

void main() {
  testWidgets('renders like and comment counts', (tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    const post = PostEntity(
      id: 1,
      type: 'social',
      postable: PostableEntity(
        id: 1,
        likesCount: 3,
        cmntsCount: 2,
      ),
    );

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(body: Center(child: PostFooter(post: post))),
          );
        },
      ),
    );

    expect(find.textContaining('3 إعجاب'), findsOneWidget);
    expect(find.textContaining('2 تعليقات'), findsOneWidget);
  });
}
