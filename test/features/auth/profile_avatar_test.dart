import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/profile/domain/entities/profile_entity.dart';
import 'package:green/features/profile/domain/entities/profile_state_entity.dart';
import 'package:green/features/profile/present/views/profile/widgets/profile_avatar.dart';

void main() {
  testWidgets('renders the avatar with the change-photo hint', (tester) async {
    const state = ProfileStateEntity(profile: ProfileEntity(id: 1, name: 'مزارع'));
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return MaterialApp(
            home: Scaffold(body: ProfileAvatar(profileState: state)),
          );
        },
      ),
    );

    expect(find.text('اضغط لتغيير الصورة'), findsOneWidget);
  });
}
