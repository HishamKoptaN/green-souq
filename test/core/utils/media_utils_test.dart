import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/models/media_model.dart';
import 'package:green/core/utils/media_utils.dart';

void main() {
  test('detects video by file type', () {
    expect(isVideoMedia(const MediaModel(fileType: 'video')), isTrue);
    expect(isVideoMedia(const MediaModel(fileType: 'video/mp4')), isTrue);
  });

  test('detects video by extension, case insensitive', () {
    for (final ext in ['mp4', 'mov', 'avi', 'mkv', 'webm', 'm4v', '3gp']) {
      expect(
        isVideoMedia(MediaModel(filePath: 'clip.$ext')),
        isTrue,
        reason: ext,
      );
      expect(
        isVideoMedia(MediaModel(filePath: 'CLIP.${ext.toUpperCase()}')),
        isTrue,
        reason: ext,
      );
    }
  });

  test('treats images and unknown media as non video', () {
    expect(isVideoMedia(const MediaModel(filePath: 'photo.jpg')), isFalse);
    expect(isVideoMedia(const MediaModel()), isFalse);
  });

  test('extension mirrors the helper', () {
    expect(const MediaModel(filePath: 'a.mp4').isVideo, isTrue);
    expect(const MediaModel(filePath: 'a.png').isVideo, isFalse);
  });
}
