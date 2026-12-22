import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/posts/present/view/widgets/create_post_widgets/media/create_post_media_utils.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  test('detects video by mime type', () {
    expect(isVideoFile(XFile('a', mimeType: 'video/mp4')), isTrue);
  });

  test('detects video by extension, case insensitive', () {
    for (final ext in ['mp4', 'mov', 'avi', 'mkv', 'webm', 'm4v', '3gp']) {
      expect(isVideoFile(XFile('clip.$ext')), isTrue, reason: ext);
      expect(isVideoFile(XFile('CLIP.${ext.toUpperCase()}')), isTrue, reason: ext);
    }
  });

  test('treats images and unknown files as non video', () {
    expect(isVideoFile(XFile('photo.jpg')), isFalse);
    expect(isVideoFile(XFile('photo.png', mimeType: 'image/png')), isFalse);
    expect(isVideoFile(XFile('no_extension')), isFalse);
  });
}
