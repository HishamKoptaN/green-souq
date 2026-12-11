import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/di/dependency_injection.dart';
import '../../../../core/theme/extensions/theme_ext.dart';
import '../../../../core/utils/services/device_service.dart';
import '../../../../core/widgets/coming_soon_modal.dart';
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
import 'mfa_view.dart';

/// شاشة الإعدادات: تفضيلات التطبيق، الإشعارات، الأمان والخصوصية.
Future<List<MultiFactorInfo>> _enrolledFactors() async {
  try {
    return await FirebaseAuth.instance.currentUser?.multiFactor
            .getEnrolledFactors() ??
        const <MultiFactorInfo>[];
  } catch (_) {
    return const <MultiFactorInfo>[];
  }
}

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
          FutureBuilder(
            future: _enrolledFactors(),
            builder: (context, snapshot) {
              final active = (snapshot.data ?? const <MultiFactorInfo>[])
                  .isNotEmpty;
              return ServiceTile(
                icon: LucideIcons.shieldHalf,
                title: 'التحقق بخطوتين (2FA)',
                badgeText: active ? 'مفعل' : 'غير مفعل',
                onTap: () {
                  context.push('/${MfaView.routeName}');
                },
              );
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
          _sectionTitle(context, 'الجلسات النشطة'),
          FutureBuilder(
            future: DeviceService.getDeviceInfo(),
            builder: (context, snapshot) {
              final device = snapshot.data;
              return ListTile(
                leading: Icon(
                  LucideIcons.smartphone,
                  color: context.colorScheme.primary,
                ),
                title: Text(device?.model ?? 'هذا الجهاز'),
                subtitle: Text(device?.os ?? DeviceService.getPlatformInfo()),
                trailing: Container(
                  padding: .symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: context.colorScheme.primaryContainer,
                    borderRadius: .circular(8.r),
                  ),
                  child: Text(
                    'الجلسة الحالية',
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
              );
            },
          ),
          ServiceTile(
            icon: LucideIcons.monitorOff,
            title: 'إنهاء الجلسات الأخرى',
            badgeText: 'قريباً',
            onTap: () {
              openComingSoonModal(
                title: 'إدارة الجلسات',
                desc: 'ستتمكن من إنهاء جميع الجلسات الأخرى من هنا.',
              );
            },
          ),
          Padding(
            padding: .symmetric(horizontal: 16.w, vertical: 16.h),
            child: OutlinedButton.icon(
              onPressed: () async {
                await getIt<AuthBloc>().signOut();
                if (!context.mounted) return;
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
