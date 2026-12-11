import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/app_install/present/views/widgets/channels/channel_card_widget.dart';
import 'package:green/features/app_install/present/views/widgets/guide/guide_step_widget.dart';
import 'package:green/features/app_install/present/views/widgets/hero/hero_badge_item.dart';
import 'package:green/features/app_install/present/views/widgets/specs/spec_item_widget.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: SingleChildScrollView(child: child)));
    },
  );
}

void main() {
  testWidgets('renders a guide step', (tester) async {
    await tester.pumpWidget(
      wrap(
        const GuideStepWidget(
          stepNumber: '1',
          title: ' حمّل التطبيق',
          description: 'من المتجر',
        ),
      ),
    );
    expect(find.text('1'), findsOneWidget);
    expect(find.text(' حمّل التطبيق'), findsOneWidget);
  });

  testWidgets('renders a spec item', (tester) async {
    await tester.pumpWidget(
      wrap(const SpecItemWidget(label: 'الإصدار', value: '1.0.0')),
    );
    expect(find.text('الإصدار'), findsOneWidget);
    expect(find.text('1.0.0'), findsOneWidget);
  });

  testWidgets('renders a hero badge', (tester) async {
    await tester.pumpWidget(
      wrap(
        const HeroBadgeItem(
          icon: Icons.eco,
          label: 'صديق للبيئة',
          iconColor: Colors.green,
        ),
      ),
    );
    expect(find.text('صديق للبيئة'), findsOneWidget);
  });

  testWidgets('channel card triggers its callback', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      wrap(
        ChannelCardWidget(
          icon: Icons.store,
          title: 'Google Play',
          badge: 'الأفضل',
          subtitle: 'متجر التطبيقات',
          buttonLabel: 'تحميل',
          onPressed: () {
            tapped = true;
          },
        ),
      ),
    );
    expect(find.text('Google Play'), findsOneWidget);
    await tester.tap(find.text('تحميل'));
    await tester.pump();
    expect(tapped, isTrue);
  });
}
