import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../core/theme/extensions/theme_ext.dart';
import '../../../../../core/widgets/forms/translated_text.dart';

/// أزرار التثبيت على الويب: فتح التطبيق على الجهاز أو التثبيت من المتجر.
class WebInstallCtaSection extends StatelessWidget {
  const WebInstallCtaSection({super.key});

  static const String storeUrl =
      'https://play.google.com/store/apps/details?id=com.greensouq.app';
  static const String appScheme = 'greensouq://open';

  Future<void> _openOnDevice(BuildContext context) async {
    if (kIsWeb) {
      try {
        final uri = Uri.parse(appScheme);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
          return;
        }
      } catch (_) {
        // المتصفحات لا تسمح بالتحقق من المخططات المخصصة — نكمل للمتجر.
      }
    }
    if (!context.mounted) return;
    await _openStore(context);
  }

  Future<void> _openStore(BuildContext context) async {
    final uri = Uri.parse(storeUrl);
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
        return;
      }
    } catch (_) {
      // تجاهل ونعرض رسالة للمستخدم.
    }
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: TrText('تعذّر فتح متجر التطبيقات')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: .all(16.r),
        child: Column(
          crossAxisAlignment: .start,
          spacing: 12.h,
          children: [
            Row(
              children: [
                Icon(
                  LucideIcons.smartphone,
                  size: 20.r,
                  color: context.colorScheme.primary,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: TrText(
                    'استخدم التطبيق على جهازك',
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: .bold,
                    ),
                  ),
                ),
              ],
            ),
            Wrap(
              spacing: 12.w,
              runSpacing: 12.h,
              children: [
                SizedBox(
                  width: 200.w,
                  child: FilledButton.icon(
                    onPressed: () {
                      _openOnDevice(context);
                    },
                    icon: Icon(LucideIcons.externalLink, size: 16.r),
                    label: const TrText('افتح التطبيق على جهازك'),
                    style: FilledButton.styleFrom(fixedSize: Size(200.w, 50.h)),
                  ),
                ),
                SizedBox(
                  width: 200.w,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      _openStore(context);
                    },
                    icon: FaIcon(FontAwesomeIcons.googlePlay, size: 16.r),
                    label: const TrText('ثبّت من Google Play'),
                    style: OutlinedButton.styleFrom(
                      fixedSize: Size(200.w, 50.h),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
