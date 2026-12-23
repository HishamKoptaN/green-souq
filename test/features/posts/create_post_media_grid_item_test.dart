import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/posts/domain/entities/create_post_entity.dart';
import 'package:green/features/posts/posts/present/view/widgets/create_post_widgets/media/create_post_media_grid_item.dart';
import 'package:image_picker/image_picker.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(
        home: Scaffold(
          body: SizedBox(width: 200, height: 200, child: child),
        ),
      );
    },
  );
}

void main() {
  testWidgets('renders the video badge for a video file', (tester) async {
    await tester.pumpWidget(
      wrap(
        GreenCreatePostMediaGridItem(
          createPost: CreatePostEntity(mediaFiles: [XFile('clip.mp4')]),
          index: 0,
        ),
      ),
    );

    expect(find.text('فيديو'), findsOneWidget);
    expect(find.byIcon(Icons.play_arrow), findsOneWidget);
    expect(find.byIcon(Icons.videocam), findsOneWidget);
  });

  testWidgets('renders the image badge for an image file', (tester) async {
    await tester.pumpWidget(
      wrap(
        GreenCreatePostMediaGridItem(
          createPost: CreatePostEntity(mediaFiles: [XFile('photo.jpg')]),
          index: 0,
        ),
      ),
    );

    expect(find.text('صورة'), findsOneWidget);
    expect(find.byIcon(Icons.image), findsOneWidget);
  });

  testWidgets('renders nothing when the index is out of range', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        GreenCreatePostMediaGridItem(
          createPost: const CreatePostEntity(),
          index: 3,
        ),
      ),
    );

    expect(find.text('صورة'), findsNothing);
    expect(find.text('فيديو'), findsNothing);
  });
}
