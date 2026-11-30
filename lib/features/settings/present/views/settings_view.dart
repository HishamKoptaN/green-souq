import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/di/dependency_injection.dart';
import '../../../../core/theme/extensions/theme_ext.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../auth/auth/present/bloc/auth_bloc.dart';
import '../../../auth/change_pass/present/views/change_pass_view.dart';
import '../../../auth/sign_in/present/views/sign_in_view.dart';
import '../../../drawer/widgets/theme_mode_tile.dart';
import '../../../drawer/service_tile.dart';
import '../../../legal/present/views/delete_account_view.dart';
import '../../../legal/present/views/privacy_policy_view.dart';
import '../../../../core/language/view/select_language.dart';
import '../../../notifications/present/view/notifications_view.dart';

/// شاشة الإعدادات: تفضيلات التطبيق، الإشعارات، الأمان والخصوصية.
class SettingsView extends StatelessWidget {
  const SettingsView({super.key});
  static const String routeName = 'settings';

  Widget _sectionTitle(BuildContext context, String title) {
    return Padding(
      padding: .symmetric(horizontal: 12.w, vertical: 8.h),
      child: Text(
        title,
        style: context.textTheme.titleMedium?.copyWith(fontWeight: .bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView(
        padding: .symmetric(vertical: 8.h),
        children: [
          _sectionTitle(context, 'تفضيلات التطبيق'),
          const ThemeModeTile(),
          ServiceTile(
            icon: LucideIcons.languages,
            title: 'لغة التطبيق',
            onTap: () {
              context.push('/${SelectLanguageView.routeName}');
            },
          ),
          ServiceTile(
            icon: LucideIcons.bell,
            title: 'الإشعارات',
            onTap: () {
              context.push('/${NotificationsView.routeName}');
            },
          ),
          _sectionTitle(context, 'الأمان والخصوصية'),
          ServiceTile(
            icon: LucideIcons.lockKeyhole,
            title: 'تغيير كلمة المرور',
            onTap: () {
              context.push('/${ChangePassView.routeName}');
            },
          ),
          ServiceTile(
            icon: LucideIcons.shieldCheck,
            title: 'سياسة الخصوصية',
            onTap: () {
              context.push('/${PrivacyPolicyView.routeName}');
            },
          ),
          ServiceTile(
            icon: LucideIcons.userRoundX,
            title: 'حذف الحساب',
            onTap: () {
              context.push('/${DeleteAccountView.routeName}');
            },
          ),
          Padding(
            padding: .symmetric(horizontal: 16.w, vertical: 16.h),
            child: OutlinedButton.icon(
              onPressed: () {
                getIt<AuthBloc>().add(const AuthEvent.signedOut());
                context.go('/${SignInView.routeName}');
              },
              icon: Icon(LucideIcons.logOut, size: 18.r),
              label: const Text('تسجيل الخروج'),
              style: OutlinedButton.styleFrom(
                foregroundColor: context.colorScheme.error,
                side: BorderSide(
                  color: context.colorScheme.error.withValues(alpha: 0.5),
                ),
                shape: RoundedRectangleBorder(borderRadius: .circular(16.r)),
                padding: .symmetric(vertical: 12.h),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
