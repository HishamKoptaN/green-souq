import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/profile/domain/entities/profile_entity.dart';
import 'package:green/features/profile/present/views/edited_profile/widgets/profile_metrics_widget.dart';
import 'package:green/features/profile/present/views/profile/widgets/profile_header_card.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: SingleChildScrollView(child: child)));
    },
  );
}

void main() {
  testWidgets('renders the profile header name', (tester) async {
    const profile = ProfileEntity(id: 1, name: 'مزارع الواحة');

    await tester.pumpWidget(wrap(const ProfileHeaderCard(profile: profile)));

    expect(find.text('مزارع الواحة'), findsOneWidget);
  });

  testWidgets('renders posts and followers counts', (tester) async {
    await tester.pumpWidget(
      wrap(const ProfileMetricsWidget(postsCount: 5, followersCount: 12)),
    );

    expect(find.text('5'), findsOneWidget);
    expect(find.text('12'), findsOneWidget);
    expect(find.text('المنشورات'), findsOneWidget);
    expect(find.text('المتابعون'), findsOneWidget);
  });
}
