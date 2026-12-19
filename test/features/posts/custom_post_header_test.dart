import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/posts/domain/entities/posts_res_entity.dart';
import 'package:green/features/posts/posts/present/view/widgets/post/custom_header_post.dart';

void main() {
  testWidgets('renders the post author name', (tester) async {
    const post = PostEntity(
      id: 1,
      author: AuthorEntity(id: 2, name: 'مزارع', avatar: null),
      createdAt: '2026-01-01T00:00:00Z',
    );
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(body: CustomPostHeader(post: post)),
          );
        },
      ),
    );

    expect(find.text('مزارع'), findsOneWidget);
  });
}
