import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/drawer/widgets/drawer_user_info_card.dart';
import 'package:green/features/profile/domain/entities/profile_entity.dart';

void main() {
  testWidgets('renders the signed-in user name and type', (tester) async {
    const profile = ProfileEntity(id: 1, name: 'مزارع', bio: 'نبذة عن المزارع');
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(body: DrawerUserInfoCard(profile: profile)),
          );
        },
      ),
    );

    expect(find.text('مزارع'), findsOneWidget);
    expect(find.text('نبذة عن المزارع'), findsOneWidget);
  });
}
