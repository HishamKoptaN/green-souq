import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:go_router/go_router.dart';

import 'core/di/dependency_injection.dart';
import 'core/config/supabase_config.dart';
import 'core/navigation/bottom_nav_config.dart';
import 'core/routing/require_sign_in.dart';
import 'core/localization/auto_localizer.dart';
import 'core/theme/extensions/theme_ext.dart';
import 'core/widgets/custom_scaffold.dart';
import 'core/widgets/theme_toggle_button.dart';
import 'features/notifications/present/view/notifications_view.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'features/auth/auth/present/bloc/auth_bloc.dart';
import 'features/auth/sign_up/domain/entities/sign_up_req_entity.dart';
import 'features/profile/present/bloc/profile_bloc.dart';
import 'features/profile/present/views/profile/profile_view.dart';
import 'profile_icon_btn.dart';
import 'features/drawer/drawer_card.dart';
import 'features/posts/posts/present/bloc/posts_bloc.dart';

class ScaffoldWithNavBar extends StatefulWidget {
  final StatefulNavigationShell navigationShell;
  const ScaffoldWithNavBar({super.key, required this.navigationShell});

  @override
  State<ScaffoldWithNavBar> createState() => _ScaffoldWithNavBarState();
}

class _ScaffoldWithNavBarState extends State<ScaffoldWithNavBar> {
  /// لتنبيه الزائر مرة واحدة فقط عند دخول الأقسام الشخصية (محفوظ محلياً).
  bool _guestNoticeShown = false;
  static const String _guestNoticeKey = 'guest_signin_notice_shown';

  String get _title {
    return switch (widget.navigationShell.currentIndex) {
      NavBranches.shops => 'المحلات والزراعة',
      NavBranches.engineers => 'مهندسين التوزيع',
      NavBranches.jobs => 'الوظائف',
      NavBranches.products => 'المنتجات',
      NavBranches.profile => 'حسابي',
      NavBranches.settings => 'الإعدادات',
      _ => 'الرئيسية',
    };
  }

  @override
  void initState() {
    super.initState();
    _loadGuestNotice();
  }

  Future<void> _loadGuestNotice() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!mounted) {
        return;
      }
      _guestNoticeShown = prefs.getBool(_guestNoticeKey) ?? false;
    } catch (_) {
      // تجاهل غياب التخزين المحلي؛ الافتراضي لا تنبيه إضافي.
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      drawer: DrawerCard(),
      appBar: AppBar(
        title: Text(_title),
        actionsPadding: .symmetric(horizontal: 8.w),
        leading: Builder(
          builder: (BuildContext context) {
            return Container(
              height: 26.r,
              width: 26.r,
              margin: .all(10.r),
              decoration: BoxDecoration(borderRadius: .circular(12.r)),
              child: IconButton(
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
                icon: FaIcon(
                  FontAwesomeIcons.sliders,
                  color: context.colorScheme.onPrimary.withValues(alpha: 0.8),
                  size: 20.r,
                ),
              ),
            );
          },
        ),
        actions: [
          NotificationIconButtonNorm(
            hasUnread: true,
            onTap: () {
              context.push(NotificationsView.routeName);
            },
          ),
          const ThemeToggleButton(),
          ProfileIconButton(
            onTap: () {
              context.go(ProfileView.routeName);
            },
          ),
        ],
      ),
      body: widget.navigationShell,
      bottomNavigationBar: BlocBuilder<AuthBloc, AuthState>(
        bloc: getIt<AuthBloc>(),
        builder: (context, authState) {
          // الزائر يتصفح كل أقسام التطبيق من الشريط السفلي. بعد الهجرة إلى
          // Supabase يصبح حساب الزائر Anonymous «مصادقاً»، فنكشفه من الجلسة
          // نفسها بدل حالة unauthenticated وحدها.
          final isGuest =
              SupabaseConfig.isGuestUser ||
              authState.maybeWhen(
                unauthenticated: () {
                  return true;
                },
                orElse: () {
                  return false;
                },
              );
          return BlocBuilder<ProfileBloc, ProfileState>(
            bloc: getIt<ProfileBloc>(),
            builder: (context, state) {
              final tabs = isGuest
                  ? guestBottomNavTabs()
                  : bottomNavTabs(
                      state.profile?.profile.userType ?? UserType.farmer,
                    );
              final branches = tabs.map((tab) => tab.branch).toList();
              final selected = branches.indexOf(
                widget.navigationShell.currentIndex,
              );
              return FutureBuilder<List<String>>(
                future: Future.wait(
                  tabs.map(
                    (tab) => AutoLocalizer.translate(
                      tab.label,
                      Localizations.localeOf(context).languageCode,
                    ),
                  ),
                ),
                initialData: tabs.map((tab) => tab.label).toList(),
                builder: (context, labelsSnapshot) {
                  final labels = labelsSnapshot.data ?? const <String>[];
                  return BottomNavigationBar(
                    type: .fixed,
                    backgroundColor: context.colorScheme.onPrimary,
                    currentIndex: selected < 0 ? 0 : selected,
                    onTap: (i) {
                      // الأقسام الشخصية تحتاج حساباً؛ الزائر يتصفحها بعد تنبيه لطيف.
                      if (isGuest &&
                          !_guestNoticeShown &&
                          (branches[i] == NavBranches.profile ||
                              branches[i] == NavBranches.settings)) {
                        _guestNoticeShown = true;
                        try {
                          SharedPreferences.getInstance().then(
                            (prefs) => prefs.setBool(_guestNoticeKey, true),
                          );
                        } catch (_) {
                          // تجاهل فشل الحفظ؛ التنبيه يُطبّق لهذه الجلسة.
                        }
                        requireSignIn(context);
                      }
                      // عند العودة للرئيسية نُعيد تحميل المنشورات؛ صفحة الملف الشخصي
                      // تستخدم نفس الـ PostsBloc بفلتر "me" فتُفرغ حالة الرئيسية.
                      if (branches[i] == NavBranches.home) {
                        getIt<PostsBloc>().add(
                          const .watch(type: null, userId: null),
                        );
                      }
                      widget.navigationShell.goBranch(
                        branches[i],
                        initialLocation:
                            branches[i] == widget.navigationShell.currentIndex,
                      );
                    },
                    selectedLabelStyle: context.textTheme.labelLarge?.copyWith(
                      fontWeight: .bold,
                    ),
                    unselectedLabelStyle: context.textTheme.labelSmall
                        ?.copyWith(fontWeight: .bold),
                    elevation: 0,
                    selectedFontSize: isGuest ? 10 : 14,
                    unselectedFontSize: isGuest ? 9 : 12,
                    selectedItemColor: context.colorScheme.primary,
                    unselectedItemColor: context.colorScheme.onSurfaceVariant,
                    items: tabs
                        .asMap()
                        .entries
                        .map(
                          (entry) => BottomNavigationBarItem(
                            icon: Icon(entry.value.icon, size: 22.r),
                            activeIcon: Icon(entry.value.icon, size: 22.r),
                            label: labels[entry.key],
                          ),
                        )
                        .toList(),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

class NotificationIconButtonNorm extends StatelessWidget {
  final bool hasUnread;
  final VoidCallback onTap;

  const NotificationIconButtonNorm({
    super.key,
    required this.hasUnread,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: .circular(12.r),
      child: Container(
        height: 30.r,
        width: 30.r,
        margin: .all(8.r),
        decoration: BoxDecoration(borderRadius: .circular(12.r)),
        child: Stack(
          alignment: .center,
          children: [
            Icon(Icons.notifications_none_rounded, size: 26.r),
            if (hasUnread)
              Positioned(
                top: 2.r,
                left: 0.r,
                child: Container(
                  height: 10.r,
                  width: 10.r,
                  decoration: BoxDecoration(
                    color: context.colorScheme.error,
                    shape: .circle,
                    border: .all(
                      color: context.colorScheme.surfaceContainerHighest,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class NotificationIconButton extends StatelessWidget {
  final bool hasUnread;
  final VoidCallback onTap;

  const NotificationIconButton({
    super.key,
    required this.hasUnread,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: .circular(12.r),
      child: Container(
        height: 30.r,
        width: 30.r,
        margin: .all(8.r),
        decoration: BoxDecoration(
          color: context.colorScheme.primary.withValues(alpha: 0.1),
          borderRadius: .circular(12.r),
        ),
        child: Stack(
          alignment: .center,
          children: [
            FaIcon(
              FontAwesomeIcons.bell,
              color: context.colorScheme.onSurface,
              size: 22.r,
            ),
            if (hasUnread)
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: context.colorScheme.error,
                    shape: .circle,
                    border: .all(
                      color: context.colorScheme.error.withValues(alpha: .35),
                      width: 1.5,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
