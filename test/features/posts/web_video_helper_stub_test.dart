import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/posts/present/view/widgets/post/video_preview/web_video_helper_stub.dart';

void main() {
  test('registerWebVideo throws on non web platforms', () {
    expect(
      () => registerWebVideo(videoBytes: null, videoUrl: 'https://x/a.mp4'),
      throwsUnsupportedError,
    );
  });

  test('disposeWebVideo is a safe no-op', () {
    expect(() => disposeWebVideo('view-1'), returnsNormally);
  });
}
