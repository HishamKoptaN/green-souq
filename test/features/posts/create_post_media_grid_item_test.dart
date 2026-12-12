import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/di/dependency_injection.dart';
import 'package:green/features/posts/posts/domain/entities/create_post_entity.dart';
import 'package:green/features/posts/posts/present/bloc/posts_bloc.dart';
import 'package:green/features/posts/posts/present/view/widgets/create_post_widgets/media/create_post_media_grid_item.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockPostsBloc extends Mock implements PostsBloc {}

Widget _wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: child));
    },
  );
}

void main() {
  late _MockPostsBloc postsBloc;

  setUpAll(() {
    registerFallbackValue(
      const PostsEvent.updateData(createPost: CreatePostEntity()),
    );
  });

  setUp(() {
    postsBloc = _MockPostsBloc();
    if (getIt.isRegistered<PostsBloc>()) {
      getIt.unregister<PostsBloc>();
    }
    getIt.registerSingleton<PostsBloc>(postsBloc);
  });

  tearDown(() async {
    if (getIt.isRegistered<PostsBloc>()) {
      await getIt.unregister<PostsBloc>(disposingFunction: (_) async {});
    }
  });

  final createPost = CreatePostEntity(
    mediaFiles: [XFile('clip_one.mp4'), XFile('clip_two.mp4')],
  );

  testWidgets('renders nothing when the file is missing', (tester) async {
    await tester.pumpWidget(
      _wrap(GreenCreatePostMediaGridItem(createPost: createPost, index: 5)),
    );
    await tester.pump();

    expect(find.byType(GestureDetector), findsNothing);
  });

  testWidgets('renders a video placeholder with a play icon', (tester) async {
    await tester.pumpWidget(
      _wrap(
        SizedBox(
          width: 120,
          height: 120,
          child: GreenCreatePostMediaGridItem(createPost: createPost, index: 0),
        ),
      ),
    );
    await tester.pump();

    expect(find.byIcon(Icons.play_arrow), findsOneWidget);
    expect(find.byIcon(Icons.close), findsOneWidget);
  });

  testWidgets('tapping close removes the file via updateData', (tester) async {
    await tester.pumpWidget(
      _wrap(
        SizedBox(
          width: 120,
          height: 120,
          child: GreenCreatePostMediaGridItem(createPost: createPost, index: 0),
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.byIcon(Icons.close));
    await tester.pump();

    final captured =
        verify(() => postsBloc.add(captureAny())).captured.single as PostsEvent;
    captured.map(
      updateData: (event) {
        expect(event.createPost.mediaFiles, hasLength(1));
        expect(event.createPost.mediaFiles!.single.path, 'clip_two.mp4');
      },
      watch: (_) => fail('unexpected event'),
      fetchNext: (_) => fail('unexpected event'),
      refresh: (_) => fail('unexpected event'),
      createPost: (_) => fail('unexpected event'),
      draft: (_) => fail('unexpected event'),
      sharePost: (_) => fail('unexpected event'),
      report: (_) => fail('unexpected event'),
      hide: (_) => fail('unexpected event'),
      deletePost: (_) => fail('unexpected event'),
    );
  });
}
