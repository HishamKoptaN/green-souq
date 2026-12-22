import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/profile/present/views/profile/widgets/profile_avatar_image.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: child));
    },
  );
}

void main() {
  testWidgets('shows the avatar placeholder for an empty path', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(const ProfileAvatarImage(imagePath: '')));

    expect(find.byIcon(Icons.person_rounded), findsOneWidget);
  });

  testWidgets('renders a data url image from memory', (tester) async {
    // 1x1 transparent PNG
    const dataUrl =
        'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8Xw8AAwMCAO+ip1sAAAAASUVORK5CYII=';
    await tester.pumpWidget(
      wrap(const ProfileAvatarImage(imagePath: dataUrl)),
    );

    expect(find.byType(Image), findsOneWidget);
    expect(find.byIcon(Icons.person_rounded), findsNothing);
  });

  testWidgets('renders a network image for http paths', (tester) async {
    await tester.pumpWidget(
      wrap(
        const ProfileAvatarImage(imagePath: 'https://example.com/a.png'),
      ),
    );

    expect(find.byType(CachedNetworkImage), findsOneWidget);
  });
}
