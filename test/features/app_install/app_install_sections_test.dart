import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/app_install/present/views/widgets/channels/app_install_channels_list.dart';
import 'package:green/features/app_install/present/views/widgets/guide/app_install_guide_section.dart';
import 'package:green/features/app_install/present/views/widgets/hero/app_install_hero_header.dart';
import 'package:green/features/app_install/present/views/widgets/qr/app_install_qr_section.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: SingleChildScrollView(child: child)));
    },
  );
}

void main() {
  testWidgets('renders the install hero header', (tester) async {
    await tester.pumpWidget(wrap(const AppInstallHeroHeader()));
    expect(find.text('السوق الأخضر'), findsWidgets);
  });

  testWidgets('renders the channels section', (tester) async {
    await tester.pumpWidget(wrap(const AppInstallChannelsList()));
    expect(find.text('قنوات التثبيت والتحميل'), findsOneWidget);
  });

  testWidgets('renders the quick install guide', (tester) async {
    await tester.pumpWidget(wrap(const AppInstallGuideSection()));
    expect(find.text('خطوات التثبيت السريع لملف الثبيت'), findsOneWidget);
  });

  testWidgets('renders the QR install section', (tester) async {
    await tester.pumpWidget(wrap(const AppInstallQrSection()));
    expect(find.text('التثبيت عبر مسح الكاميرا'), findsOneWidget);
  });
}
