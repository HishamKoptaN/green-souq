import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/widgets/custom_image.dart';

void main() {
  testWidgets('previews a base64 data url image from memory', (tester) async {
    // 1x1 transparent PNG
    const dataUrl =
        'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8Xw8AAwMCAO+ip1sAAAAASUVORK5CYII=';
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(body: CustomImage(path: dataUrl)),
          );
        },
      ),
    );
    await tester.pump();

    expect(find.byType(Image), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('falls back to placeholder for an invalid data url', (
    tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(
              body: CustomImage(path: 'data:image/png;base64,%%%'),
            ),
          );
        },
      ),
    );
    await tester.pump();

    expect(find.byIcon(Icons.image), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
