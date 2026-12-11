import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/profile/present/views/profile/widgets/profile_avatar_image.dart';

void main() {
  testWidgets('renders the avatar placeholder when no image is provided', (
    tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(body: ProfileAvatarImage(imagePath: null)),
          );
        },
      ),
    );

    expect(find.byType(ProfileAvatarImage), findsOneWidget);
    // عند غياب صورة المستخدم، تظهر أيقونة مستخدم وليست أيقونة صورة.
    expect(find.byIcon(Icons.person_rounded), findsWidgets);
    expect(find.byIcon(Icons.image), findsNothing);
  });
}
