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
}
