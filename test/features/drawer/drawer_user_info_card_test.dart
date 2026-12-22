import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/drawer/widgets/drawer_user_info_card.dart';
import 'package:green/features/profile/domain/entities/profile_entity.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: child));
    },
  );
}

void main() {
  testWidgets('renders the user name and bio', (tester) async {
    await tester.pumpWidget(
      wrap(
        const DrawerUserInfoCard(
          profile: ProfileEntity(id: 1, name: 'أحمد', bio: 'مزارع خضروات'),
        ),
      ),
    );

    expect(find.text('أحمد'), findsOneWidget);
    expect(find.text('مزارع خضروات'), findsOneWidget);
    expect(find.byIcon(Icons.verified), findsOneWidget);
  });

  testWidgets('shows the avatar placeholder when no avatar exists', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(const DrawerUserInfoCard(profile: ProfileEntity(id: 2))),
    );

    expect(find.byIcon(Icons.person_rounded), findsOneWidget);
  });

  testWidgets('renders empty strings for missing name and bio', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(const DrawerUserInfoCard(profile: ProfileEntity(id: 3))),
    );

    expect(find.text(''), findsNWidgets(2));
  });
}
