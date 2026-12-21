import 'package:material_ui/material_ui.dart';
import 'package:green/features/auth/sign_up/domain/entities/sign_up_req_entity.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// ثوابت فروع الشريط السفلي (ترتيب الفروع في StatefulShellRoute).
abstract final class NavBranches {
  static const int home = 0;
  static const int shops = 1;
  static const int engineers = 2;
  static const int jobs = 3;
  static const int products = 4;
  static const int profile = 5;
  static const int settings = 6;
}

/// تبويب في الشريط السفلي يرتبط بأحد فروع التنقل.
class BottomNavTab {
  const BottomNavTab({
    required this.label,
    required this.icon,
    required this.branch,
  });

  final String label;
  final IconData icon;
  final int branch;
}

/// التبويب المتغيّر حسب نوع الحساب.
BottomNavTab dynamicTabFor(UserType type) {
  return switch (type) {
    UserType.shop || UserType.agriculturalToolsMerchant => const BottomNavTab(
      label: 'المحلات والزراعة',
      icon: LucideIcons.store,
      branch: NavBranches.shops,
    ),
    UserType.salesEngineer ||
    UserType.technicalSupportEngineer ||
    UserType.landscapeEngineer ||
    UserType.agriculturalMechanizationEngineer => const BottomNavTab(
      label: 'مهندسين التوزيع',
      icon: LucideIcons.users,
      branch: NavBranches.engineers,
    ),
    UserType.jobSeeker => const BottomNavTab(
      label: 'الوظائف',
      icon: LucideIcons.briefcase,
      branch: NavBranches.jobs,
    ),
    UserType.farmer => const BottomNavTab(
      label: 'المنتجات',
      icon: LucideIcons.leaf,
      branch: NavBranches.products,
    ),
  };
}

/// تبويب المحلات (يشمل محلات الأدوات الزراعية).
const BottomNavTab shopsTab = BottomNavTab(
  label: 'المحلات',
  icon: LucideIcons.store,
  branch: NavBranches.shops,
);

/// تبويب المهندسين (مبيعات واستشارات زراعية وفنية).
const BottomNavTab engineersTab = BottomNavTab(
  label: 'المهندسين',
  icon: LucideIcons.users,
  branch: NavBranches.engineers,
);

/// ترتيب التبويبات: الرئيسية + التبويب المتغيّر + حسابي + الإعدادات.
/// المزارع يرى أيضاً المحلات (بما فيها محلات الأدوات الزراعية)
/// والمهندسين (مبيعات واستشارات زراعية وفنية).
List<BottomNavTab> bottomNavTabs(UserType type) => [
  const BottomNavTab(
    label: 'الرئيسية',
    icon: LucideIcons.home,
    branch: NavBranches.home,
  ),
  if (type == UserType.farmer) ...[shopsTab, engineersTab],
  dynamicTabFor(type),
  const BottomNavTab(
    label: 'حسابي',
    icon: LucideIcons.user,
    branch: NavBranches.profile,
  ),
  const BottomNavTab(
    label: 'الإعدادات',
    icon: LucideIcons.settings,
    branch: NavBranches.settings,
  ),
];

/// الزائر يتصفح كل أقسام التطبيق؛ التسميات مختصرة لتناسب الشريط السفلي.
List<BottomNavTab> guestBottomNavTabs() => const [
  BottomNavTab(
    label: 'الرئيسية',
    icon: LucideIcons.home,
    branch: NavBranches.home,
  ),
  BottomNavTab(
    label: 'المحلات',
    icon: LucideIcons.store,
    branch: NavBranches.shops,
  ),
  BottomNavTab(
    label: 'المهندسين',
    icon: LucideIcons.users,
    branch: NavBranches.engineers,
  ),
  BottomNavTab(
    label: 'الوظائف',
    icon: LucideIcons.briefcase,
    branch: NavBranches.jobs,
  ),
  BottomNavTab(
    label: 'المنتجات',
    icon: LucideIcons.leaf,
    branch: NavBranches.products,
  ),
  BottomNavTab(
    label: 'حسابي',
    icon: LucideIcons.user,
    branch: NavBranches.profile,
  ),
  BottomNavTab(
    label: 'الإعدادات',
    icon: LucideIcons.settings,
    branch: NavBranches.settings,
  ),
];
