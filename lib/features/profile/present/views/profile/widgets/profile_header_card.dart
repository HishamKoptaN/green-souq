import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:go_router/go_router.dart';
import 'package:green/core/utils/extensions/date_time_extensions.dart';
import 'package:green/features/profile/present/views/edited_profile/edit_profile_view.dart';

import '../../../../../../core/theme/extensions/theme_ext.dart';
import '../../../../../../core/widgets/forms/translated_text.dart';
import '../../../../domain/entities/profile_entity.dart';
import '../../../../../auth/sign_up/domain/entities/sign_up_req_entity.dart';
import '../../edited_profile/widgets/profile_metrics_widget.dart';
import 'profile_avatar_image.dart';

class ProfileHeaderCard extends StatelessWidget {
  const ProfileHeaderCard({super.key, required this.profile});
  final ProfileEntity profile;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .all(16.r),
      decoration: BoxDecoration(
        color: context.colorScheme.onPrimary,
        borderRadius: .circular(16.r),
        border: .all(color: context.colorScheme.outlineVariant),
      ),
      child: Column(
        children: [
          ProfileAvatarImage(imagePath: profile.avatar),
          Gap(12.h),
          Row(
            mainAxisAlignment: .center,
            children: [
              TrText(
                profile.name ?? '',
                style: context.textTheme.headlineSmall?.copyWith(
                  fontWeight: .bold,
                ),
              ),
              Gap(4.w),
              if (profile.verified ?? false)
                Icon(
                  Icons.verified,
                  size: 18.r,
                  color: context.colorScheme.primary,
                ),
            ],
          ),
          if (profile.userType != null) ...[
            Gap(6.h),
            Container(
              padding: .symmetric(horizontal: 10.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: context.colorScheme.primaryContainer.withValues(alpha: .15),
                borderRadius: .circular(9999.r),
              ),
              child: TrText(
                profile.userType!.labelAr,
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.primary,
                  fontWeight: .w600,
                ),
              ),
            ),
          ],
          Gap(8.h),
          Text(
            profile.bio ?? '',
            style: context.textTheme.bodySmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
            textAlign: .center,
          ),
          Gap(12.h),
          Row(
            mainAxisAlignment: .center,
            children: [
              if (profile.latitude != null) ...[
                Icon(
                  Icons.location_on,
                  size: 14.r,
                  color: context.colorScheme.error,
                ),
                Gap(4.w),
                Text(
                  profile.address ?? '',
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
                Gap(8.w),
                Container(
                  height: 4.r,
                  width: 4.r,
                  decoration: BoxDecoration(
                    color: context.colorScheme.outlineVariant,
                    shape: .circle,
                  ),
                ),
                Gap(8.w),
              ],
              Icon(
                Icons.calendar_month,
                size: 14.r,
                color: context.colorScheme.tertiary,
              ),
              Gap(4.w),
              Text(
                'عضو منذ ${profile.createdAt?.toSmartDate()}',
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          Gap(12.h),
          _SocialIcons(profile: profile),
          Gap(12.h),
          Container(
            padding: .symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: context.colorScheme.tertiaryContainer.withValues(
                alpha: .15,
              ),
              borderRadius: .circular(12.r),
              border: .all(
                color: context.colorScheme.tertiary.withValues(alpha: .3),
              ),
            ),
            child: Row(
              mainAxisSize: .min,
              children: [
                Text(
                  profile.rating ?? '0.0',
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.tertiary,
                    fontWeight: .bold,
                  ),
                ),
                Gap(4.w),
                Icon(
                  Icons.star,
                  size: 16.r,
                  color: context.colorScheme.tertiary,
                ),
                Gap(6.w),
                Text(
                  '(${profile.ratingCount ?? '0'} تقييم من الاخرين)',
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Gap(16.h),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () {
                    context.push(EditProfileView.routeName);
                  },
                  style: FilledButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: .circular(12.r),
                    ),
                  ),
                  icon: Icon(Icons.edit_note, size: 18.r),
                  label: const TrText('تعديل الملف الشخصي'),
                ),
              ),
              Gap(8.w),
              Container(
                height: 40.h,
                width: 40.w,
                decoration: BoxDecoration(
                  color: context.colorScheme.surfaceContainerHigh,
                  borderRadius: .circular(12.r),
                  border: .all(color: context.colorScheme.outlineVariant),
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.qr_code,
                    size: 18.r,
                    color: context.colorScheme.onSurface,
                  ),
                ),
              ),
            ],
          ),
          Gap(16.h),
          ProfileMetricsWidget(
            postsCount: profile.postsCount ?? 0,
            followersCount: profile.followersCount ?? 0,
          ),
        ],
      ),
    );
  }
}

class _SocialIcons extends StatelessWidget {
  const _SocialIcons({required this.profile});

  final ProfileEntity profile;

  @override
  Widget build(BuildContext context) {
    final entries = <({String url, FaIconData icon})>[
      if ((profile.facebook ?? '').isNotEmpty)
        (url: profile.facebook!, icon: FontAwesomeIcons.facebook),
      if ((profile.whatsapp ?? '').isNotEmpty)
        (url: profile.whatsapp!, icon: FontAwesomeIcons.whatsapp),
      if ((profile.instagram ?? '').isNotEmpty)
        (url: profile.instagram!, icon: FontAwesomeIcons.instagram),
      if ((profile.tiktok ?? '').isNotEmpty)
        (url: profile.tiktok!, icon: FontAwesomeIcons.tiktok),
    ];
    if (entries.isEmpty) {
      return const SizedBox.shrink();
    }
    return Wrap(
      spacing: 12.w,
      runSpacing: 8.h,
      alignment: .center,
      children: [
        for (final entry in entries)
          InkWell(
            onTap: () {
              final uri = Uri.tryParse(entry.url);
              if (uri != null) {
                launchUrl(uri, mode: LaunchMode.externalApplication);
              }
            },
            child: Container(
              padding: .all(8.r),
              decoration: BoxDecoration(
                color: context.colorScheme.surfaceContainerHigh,
                borderRadius: .circular(12.r),
                border: .all(color: context.colorScheme.outlineVariant),
              ),
              child: FaIcon(
                entry.icon,
                size: 18.r,
                color: context.colorScheme.primary,
              ),
            ),
          ),
      ],
    );
  }
}
