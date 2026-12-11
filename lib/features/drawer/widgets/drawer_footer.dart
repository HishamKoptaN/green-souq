import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/di/dependency_injection.dart';
import '../../../core/theme/extensions/theme_ext.dart';
import '../../../core/routing/require_sign_in.dart';
import '../../../core/widgets/forms/translated_text.dart';
import '../../auth/auth/domain/usecases/auth_use_casees.dart';
import '../../auth/auth/present/bloc/auth_bloc.dart';

import 'package:go_router/go_router.dart';

import '../../auth/sign_in/present/views/sign_in_view.dart';

class DrawerFooter extends StatelessWidget {
  const DrawerFooter({super.key});

  @override
  Widget build(BuildContext context) {
    if (!isSignedIn) {
      final isGuest = FirebaseAuth.instance.currentUser?.isAnonymous ?? false;
      return Padding(
        padding: .all(16.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8.h,
          children: [
            FilledButton.icon(
              onPressed: () {
                context.go('/${SignInView.routeName}');
              },
              icon: const Icon(Icons.login),
              label: const TrText('تسجيل الدخول'),
            ),
            // حذف حساب الزائر المحفوظ للجهاز والبدء تصفحاً جديداً.
            if (isGuest)
              OutlinedButton.icon(
                onPressed: () async {
                  await getIt<AuthUseCases>().deleteGuestAccount();
                  if (!context.mounted) {
                    return;
                  }
                  Navigator.of(context).pop();
                  context.go('/${SignInView.routeName}');
                },
                icon: const Icon(Icons.refresh),
                label: const TrText('بدء تصفح جديد'),
              ),
          ],
        ),
      );
    }
    {
      return Container(
        padding: .all(16.r),
        decoration: BoxDecoration(
          color: context.colorScheme.surfaceContainerLow.withValues(alpha: 0.8),
          border: Border(
            top: BorderSide(
              color: context.colorScheme.outlineVariant.withValues(alpha: 0.3),
              width: 1.r,
            ),
          ),
        ),
        child: Row(
          children: [
            IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: Icon(
                Icons.close,
                color: context.colorScheme.onSurfaceVariant,
                size: 20.r,
              ),
              style: IconButton.styleFrom(
                backgroundColor: context.colorScheme.surfaceContainerLowest,
                shape: RoundedRectangleBorder(
                  borderRadius: .circular(12.r),
                  side: BorderSide(
                    color: context.colorScheme.outlineVariant.withValues(
                      alpha: 0.6,
                    ),
                  ),
                ),
              ),
              tooltip: 'إغلاق الدرج',
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () async {
                  await getIt<AuthBloc>().signOut();
                  if (!context.mounted) return;
                  context.go('/${SignInView.routeName}');
                },
                style: OutlinedButton.styleFrom(
                  backgroundColor: context.colorScheme.surfaceContainerLowest,
                  side: BorderSide(
                    color: context.colorScheme.error.withValues(alpha: 0.5),
                  ),
                  shape: RoundedRectangleBorder(borderRadius: .circular(16.r)),
                  padding: .symmetric(vertical: 12.h),
                ),
                icon: Icon(
                  Icons.logout,
                  color: context.colorScheme.error,
                  size: 18.r,
                ),
                label: TrText(
                  'تسجيل الخروج',
                  style: context.textTheme.labelLarge?.copyWith(
                    color: context.colorScheme.error,
                    fontWeight: .bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }
  }
}
