import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/storage/data/strategies/cloudinary_uploader.dart';

void main() {
  test('adds display transformations without changing the original asset', () {
    const raw =
        'https://res.cloudinary.com/demo/image/upload/v123/avatars/a.png';
    expect(
      cloudinaryDisplayUrl(raw),
      'https://res.cloudinary.com/demo/image/upload/f_auto,q_auto,w_400/v123/avatars/a.png',
    );
  });

  test('leaves non Cloudinary urls untouched', () {
    const raw = 'https://example.com/a.png';
    expect(cloudinaryDisplayUrl(raw), raw);
  });

  test('decodes a base64 data url back to its bytes', () {
    // bytes [1, 2, 3] encoded as base64
    expect(bytesFromDataUrl('data:image/jpeg;base64,AQID'), [1, 2, 3]);
  });

  test('returns null for non data urls and invalid payloads', () {
    expect(bytesFromDataUrl('blob:https://example.com/abc'), isNull);
    expect(bytesFromDataUrl('/local/path.jpg'), isNull);
    expect(bytesFromDataUrl('data:image/jpeg;base64,%%%'), isNull);
  });

  test('derives a filename from the data url mime type', () {
    expect(filenameFromDataUrl('data:image/png;base64,AQID'), 'avatar.png');
    expect(filenameFromDataUrl('data:image/webp;base64,AQID'), 'avatar.webp');
    expect(filenameFromDataUrl('data:image/jpeg;base64,AQID'), 'avatar.jpg');
  });

  test('builds project and environment folders around the relative path', () {
    expect(
      cloudinaryFolderPath(envName: 'dev', filePath: 'avatars'),
      'green-souq/dev/avatars',
    );
    expect(
      cloudinaryFolderPath(envName: 'prod', filePath: 'avatars'),
      'green-souq/prod/avatars',
    );
  });

  test('folder path falls back to project and environment only', () {
    expect(cloudinaryFolderPath(envName: 'dev'), 'green-souq/dev');
    expect(
      cloudinaryFolderPath(envName: 'prod', filePath: ''),
      'green-souq/prod',
    );
  });

  test('folder path trims slashes and avoids double prefixing', () {
    expect(
      cloudinaryFolderPath(envName: 'dev', filePath: '/avatars/'),
      'green-souq/dev/avatars',
    );
    expect(
      cloudinaryFolderPath(
        envName: 'dev',
        filePath: 'green-souq/dev/avatars',
      ),
      'green-souq/dev/avatars',
    );
  });
}
