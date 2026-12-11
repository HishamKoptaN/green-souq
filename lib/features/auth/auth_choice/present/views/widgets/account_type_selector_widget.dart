import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:green/features/auth/sign_up/domain/entities/sign_up_req_entity.dart';

import 'build_option_card.dart';

class AccountTypeItem {
  final UserType type;
  final String title;
  final String badgeText;
  final String subtitle;
  final IconData icon;

  const AccountTypeItem({
    required this.type,
    required this.title,
    required this.badgeText,
    required this.subtitle,
    required this.icon,
  });

  static const List<AccountTypeItem> values = [
    AccountTypeItem(
      type: UserType.shop,
      title: 'محل أدوية زراعية',
      badgeText: 'تجزئة',
      subtitle: 'بيع وشراء المنتجات',
      icon: Icons.storefront_outlined,
    ),
    AccountTypeItem(
      type: UserType.agriculturalToolsMerchant,
      title: 'تاجر أدوات زراعية',
      badgeText: 'أدوات',
      subtitle: 'بيع الأدوات والمستلزمات الزراعية',
      icon: Icons.agriculture,
    ),
    AccountTypeItem(
      type: UserType.salesEngineer,
      title: 'مهندس مبيعات',
      badgeText: 'مبيعات',
      subtitle: 'تسويق المنتجات',
      icon: Icons.badge_outlined,
    ),
    AccountTypeItem(
      type: UserType.jobSeeker,
      title: 'باحث عن عمل',
      badgeText: 'وظائف',
      subtitle: 'الفرص الزراعية والوظائف الميدانية',
      icon: Icons.work_outline,
    ),
    AccountTypeItem(
      type: UserType.technicalSupportEngineer,
      title: 'مهندس دعم فني',
      badgeText: 'دعم فني',
      subtitle: 'الصيانة والدعم الميداني للمزارع',
      icon: Icons.build_outlined,
    ),
    AccountTypeItem(
      type: UserType.landscapeEngineer,
      title: 'مهندس لاندسكيب',
      badgeText: 'لاندسكيب',
      subtitle: 'تصميم وتنفيذ المساحات الخضراء',
      icon: Icons.grass,
    ),
    AccountTypeItem(
      type: UserType.agriculturalMechanizationEngineer,
      title: 'مهندس ميكنة زراعية',
      badgeText: 'ميكنة',
      subtitle: 'إدارة المعدات والآلات الزراعية',
      icon: Icons.agriculture,
    ),
    AccountTypeItem(
      type: UserType.farmer,
      title: 'مزارع / صاحب مزرعة',
      badgeText: 'زراعة',
      subtitle: 'عرض المحاصيل للبيع , طلب عروض أسعار للمستلزمات الزراعية',
      icon: Icons.nature_people,
    ),
  ];
}

class AccountTypeSelectorWidget extends StatelessWidget {
  const AccountTypeSelectorWidget({
    super.key,
    required this.selectedType,
    required this.onChanged,
  });

  final UserType? selectedType;
  final ValueChanged<UserType> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8.h,
      children: AccountTypeItem.values.map((item) {
        return OptionWidget(
          onTap: () => onChanged(item.type),
          isSelected: selectedType == item.type,
          title: item.title,
          badgeText: item.badgeText,
          subtitle: item.subtitle,
          icon: item.icon,
        );
      }).toList(),
    );
  }
}
