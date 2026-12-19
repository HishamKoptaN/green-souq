import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/models/media_model.dart';
import 'package:green/core/utils/media_utils.dart';

void main() {
  test('isVideoMedia returns false for image media', () {
    final media = MediaModel(filePath: 'photo.jpg', fileType: 'image');
    expect(isVideoMedia(media), isFalse);
    expect(media.isVideo, isFalse);
  });

  test('isVideoMedia detects video file type', () {
    final media = MediaModel(fileType: 'video');
    expect(isVideoMedia(media), isTrue);
  });

  test('isVideoMedia detects video paths', () {
    expect(isVideoMedia(MediaModel(filePath: 'clip.mp4')), isTrue);
    expect(isVideoMedia(MediaModel(filePath: 'clip.MOV')), isTrue);
    expect(isVideoMedia(MediaModel(filePath: 'clip.webm')), isTrue);
    expect(isVideoMedia(MediaModel(filePath: 'clip.avi')), isTrue);
  });

  test('isVideoMedia returns false for null media', () {
    expect(isVideoMedia(const MediaModel()), isFalse);
  });
}
