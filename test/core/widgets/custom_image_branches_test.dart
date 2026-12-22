import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/widgets/custom_image.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: child));
    },
  );
}

void main() {
  testWidgets('shows the default placeholder for an empty path', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(const CustomImage(path: '')));

    expect(find.byIcon(Icons.image), findsOneWidget);
  });

  testWidgets('shows a custom placeholder when provided', (tester) async {
    await tester.pumpWidget(
      wrap(
        const CustomImage(
          path: '',
          placeholder: Text('بديل'),
        ),
      ),
    );

    expect(find.text('بديل'), findsOneWidget);
  });

  testWidgets('falls back to placeholder for a data url without base64', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(const CustomImage(path: 'data:image/png,not-base64')),
    );

    expect(find.byIcon(Icons.image), findsOneWidget);
  });

  testWidgets('uses Image.file for local paths and strips file scheme', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(const CustomImage(path: 'file:///tmp/a.png')),
    );

    final image = tester.widget<Image>(find.byType(Image));
    expect(image.image, isA<FileImage>());
    expect((image.image as FileImage).file.path, '/tmp/a.png');
  });

  testWidgets('uses CachedNetworkImage for http urls', (tester) async {
    await tester.pumpWidget(
      wrap(const CustomImage(path: 'https://example.com/a.png')),
    );

    expect(find.byType(CachedNetworkImage), findsOneWidget);
  });
}
