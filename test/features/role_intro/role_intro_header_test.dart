import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/role_intro/domain/entities/role_intro_slide.dart';
import 'package:green/features/role_intro/present/views/widgets/role_intro_header.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) => MaterialApp(home: Scaffold(body: child)),
  );
}

void main() {
  testWidgets('renders badge title and description', (tester) async {
    const slide = RoleIntroSlide(
      badge: 'شارة',
      title: 'عنوان',
      description: 'وصف الدور',
    );

    await tester.pumpWidget(wrap(const RoleIntroHeader(slide: slide)));

    expect(find.text('شارة'), findsOneWidget);
    expect(find.text('عنوان'), findsOneWidget);
    expect(find.text('وصف الدور'), findsOneWidget);
  });
}
