import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../features/app_install/present/views/app_install_view.dart';

import '../../../core/feature_flags/feature_flags_service.dart';
import '../../../core/feature_flags/section_gate.dart';
import '../../../core/widgets/coming_soon_modal.dart';
import '../../../features/notifications/present/view/notifications_view.dart';
import '../service_tile.dart';
import 'products_tile.dart';
import 'support/support_tiles.dart';
import 'theme_mode_tile.dart';

class DrawerMenuList extends StatelessWidget {
  const DrawerMenuList({super.key});

  @override
  Widget build(BuildContext context) {
    {
      return Column(
        children: [
          const ProductsTile(),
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
          SectionGate(
            flagKey: FeatureKeys.jobs,
            child: ServiceTile(
              icon: Icons.work_outline,
              title: 'الوظائف والعمالة',
              onTap: () {
                context.go('/jobs');
              },
            ),
          ),
          SectionGate(
            flagKey: FeatureKeys.auctions,
            child: ServiceTile(
              icon: Icons.gavel,
              title: 'المزادات',
              onTap: () {
                context.push('/auctions');
              },
            ),
          ),
          SectionGate(
            flagKey: FeatureKeys.askGreenSouq,
            child: ServiceTile(
              icon: Icons.smart_toy_outlined,
              title: 'اسأل السوق الأخضر',
              onTap: () {
                context.push('/ask-green-souq');
              },
            ),
          ),
          SectionGate(
            flagKey: FeatureKeys.greenInfo,
            child: ServiceTile(
              icon: Icons.menu_book_outlined,
              title: 'معلومات السوق الأخضر',
              onTap: () {
                context.push('/green-info');
              },
            ),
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
              Navigator.of(context).pop();
              context.push('/${NotificationsView.routeName}');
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
