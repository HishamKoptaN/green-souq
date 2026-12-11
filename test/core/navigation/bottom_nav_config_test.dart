import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/navigation/bottom_nav_config.dart';
import 'package:green/features/auth/sign_up/domain/entities/sign_up_req_entity.dart';

void main() {
  const expectedDynamicLabels = {
    UserType.shop: 'المحلات والزراعة',
    UserType.agriculturalToolsMerchant: 'المحلات والزراعة',
    UserType.salesEngineer: 'مهندسين التوزيع',
    UserType.jobSeeker: 'الوظائف',
    UserType.farmer: 'المنتجات',
  };

  for (final entry in expectedDynamicLabels.entries) {
    testWidgets('${entry.key.name}: shows fixed tabs plus its dynamic tab', (
      tester,
    ) async {
      final tabs = bottomNavTabs(entry.key);
      expect(tabs, hasLength(4));
      expect(tabs.map((tab) => tab.label).toList(), [
        'الرئيسية',
        entry.value,
        'حسابي',
        'الإعدادات',
      ]);
      expect(tabs.first.branch, NavBranches.home);
      expect(tabs[2].branch, NavBranches.profile);
      expect(tabs[3].branch, NavBranches.settings);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            bottomNavigationBar: BottomNavigationBar(
              items: tabs
                  .map(
                    (tab) => BottomNavigationBarItem(
                      icon: Icon(tab.icon),
                      label: tab.label,
                    ),
                  )
                  .toList(),
              currentIndex: 1,
              onTap: (_) {},
            ),
          ),
        ),
      );

      expect(find.text('الرئيسية'), findsOneWidget);
      expect(find.text(entry.value), findsOneWidget);
      expect(find.text('حسابي'), findsOneWidget);
      expect(find.text('الإعدادات'), findsOneWidget);
    });
  }

  testWidgets('tapping a tab routes to its mapped branch', (tester) async {
    const type = UserType.jobSeeker;
    final tabs = bottomNavTabs(type);
    final tapped = <int>[];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          bottomNavigationBar: BottomNavigationBar(
            items: tabs
                .map(
                  (tab) => BottomNavigationBarItem(
                    icon: Icon(tab.icon),
                    label: tab.label,
                  ),
                )
                .toList(),
            currentIndex: 0,
            onTap: (i) => tapped.add(tabs[i].branch),
          ),
        ),
      ),
    );

    await tester.tap(find.text('الوظائف'));
    await tester.pump();
    await tester.tap(find.text('الإعدادات'));
    await tester.pump();

    expect(tapped, [NavBranches.jobs, NavBranches.settings]);
  });

  test('guest can browse every app section from the bottom bar', () {
    final tabs = guestBottomNavTabs();
    expect(tabs, hasLength(7));
    expect(
      tabs.map((tab) => tab.branch).toList(),
      [
        NavBranches.home,
        NavBranches.shops,
        NavBranches.engineers,
        NavBranches.jobs,
        NavBranches.products,
        NavBranches.profile,
        NavBranches.settings,
      ],
    );
  });

  test('every user type maps to a unique home/profile/settings layout', () {
    for (final type in UserType.values) {
      final tabs = bottomNavTabs(type);
      expect(tabs[0].label, 'الرئيسية');
      expect(tabs[2].label, 'حسابي');
      expect(tabs[3].label, 'الإعدادات');
      expect(tabs[1].branch, isNot(NavBranches.home));
      expect(tabs[1].branch, isNot(NavBranches.profile));
      expect(tabs[1].branch, isNot(NavBranches.settings));
    }
  });
}
