import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../features/app_install/present/views/app_install_view.dart';

import '../../../core/widgets/coming_soon_modal.dart';
import '../service_tile.dart';
import 'support/support_tiles.dart';
import 'theme_mode_tile.dart';

class DrawerMenuList extends StatelessWidget {
  const DrawerMenuList({super.key});

  @override
  Widget build(BuildContext context) {
    {
      return Column(
        children: [
          ServiceTile(
            icon: Icons.eco,
            title: 'المنتجات',
            badgeText: 'قريبا',
            onTap: () {
              openComingSoonModal(
                title: 'المنتجات',
                desc: 'نعمل حالياً على إطلاق نظام رقمي متكامل لإدارة وعرض المنتجات.',
              );
            },
          ),
          ServiceTile(
            icon: Icons.receipt_long,
            title: 'الطلبيات',
            badgeText: 'قريباً',
            onTap: () {
              openComingSoonModal(
                title: 'الطلبيات',
                desc: 'نعمل حالياً على إطلاق نظام رقمي متكامل لربط طلبيات الشحنات.',
              );
            },
          ),
          ServiceTile(
            icon: Icons.work_outline,
            title: 'الوظائف والعمالة',
            onTap: () {
              context.go('/jobs');
            },
          ),
          ServiceTile(
            icon: Icons.gavel,
            title: 'المزادات',
            badgeText: 'قريباً',
            onTap: () {
              openComingSoonModal(
                title: 'المزادات',
                desc: 'منصة المزادات الرقمية المباشرة للمحاصيل الزراعية.',
              );
            },
          ),
          ServiceTile(
            icon: Icons.analytics,
            title: 'مؤشر وبورصة الأسعار',
            badgeText: 'قريبا',
            onTap: () {
              openComingSoonModal(
                title: 'مؤشر الأسعار',
                desc: 'تتبع أسعار المحاصيل والسلع الزراعية لحظياً.',
              );
            },
          ),
          ServiceTile(
            icon: Icons.notifications_active,
            title: 'الإشعارات والتنبيهات',
            hasRedDot: true,
            onTap: () {
              openComingSoonModal(
                title: 'الإشعارات',
                desc: 'تنبيهات فورية بخصوص شحناتك وعقودك.',
              );
            },
          ),
          ServiceTile(
            icon: Icons.smartphone,
            title: 'حمّل التطبيق',
            onTap: () {
              Navigator.of(context).pop();
              context.push('/${AppInstallView.routeName}');
            },
          ),
          const SupportTiles(),
          const ThemeModeTile(),
          ServiceTile(
            icon: Icons.settings,
            title: 'إعدادات الحساب والأمان',
            onTap: () {
              context.go('/settings');
            },
          ),
        ],
      );
    }
  }
}
