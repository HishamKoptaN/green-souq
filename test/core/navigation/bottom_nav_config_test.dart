import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/navigation/bottom_nav_config.dart';
import 'package:green/features/auth/sign_up/domain/entities/sign_up_req_entity.dart';

void main() {
  test('NavBranches carries the expected branch indices', () {
    expect(NavBranches.home, 0);
    expect(NavBranches.shops, 1);
    expect(NavBranches.engineers, 2);
    expect(NavBranches.jobs, 3);
    expect(NavBranches.products, 4);
    expect(NavBranches.profile, 5);
    expect(NavBranches.settings, 6);
  });

  test('dynamicTabFor maps every user type to a tab with correct branch', () {
    expect(
      dynamicTabFor(UserType.shop).branch,
      NavBranches.shops,
    );
    expect(
      dynamicTabFor(UserType.agriculturalToolsMerchant).branch,
      NavBranches.shops,
    );
    expect(
      dynamicTabFor(UserType.salesEngineer).branch,
      NavBranches.engineers,
    );
    expect(
      dynamicTabFor(UserType.technicalSupportEngineer).branch,
      NavBranches.engineers,
    );
    expect(
      dynamicTabFor(UserType.landscapeEngineer).branch,
      NavBranches.engineers,
    );
    expect(
      dynamicTabFor(UserType.agriculturalMechanizationEngineer).branch,
      NavBranches.engineers,
    );
    expect(
      dynamicTabFor(UserType.jobSeeker).branch,
      NavBranches.jobs,
    );
    expect(
      dynamicTabFor(UserType.farmer).branch,
      NavBranches.products,
    );
  });

  test('farmer tabs include shops and engineers besides products', () {
    final tabs = bottomNavTabs(UserType.farmer);
    expect(tabs.length, 6);
    expect(tabs[0].branch, NavBranches.home);
    expect(tabs[1].branch, NavBranches.shops);
    expect(tabs[2].branch, NavBranches.engineers);
    expect(tabs[3].branch, NavBranches.products);
    expect(tabs[4].branch, NavBranches.profile);
    expect(tabs[5].branch, NavBranches.settings);
  });

  test('other user types keep four tabs: home, dynamic, profile, settings', () {
    final tabs = bottomNavTabs(UserType.shop);
    expect(tabs.length, 4);
    expect(tabs[0].branch, NavBranches.home);
    expect(tabs[1].branch, NavBranches.shops);
    expect(tabs[2].branch, NavBranches.profile);
    expect(tabs[3].branch, NavBranches.settings);
  });

  test('guestBottomNavTabs returns seven tabs ending with profile and settings', () {
    final tabs = guestBottomNavTabs();
    expect(tabs.length, 7);
    expect(tabs[0].branch, NavBranches.home);
    expect(tabs[1].branch, NavBranches.shops);
    expect(tabs[2].branch, NavBranches.engineers);
    expect(tabs[3].branch, NavBranches.jobs);
    expect(tabs[4].branch, NavBranches.products);
    expect(tabs[5].branch, NavBranches.profile);
    expect(tabs[6].branch, NavBranches.settings);
  });
}
