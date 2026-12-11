import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:green/core/theme/extensions/theme_ext.dart';
import 'package:green/core/widgets/custom_scaffold.dart';

import 'widgets/ads/banner_468x60_ad.dart';
import 'widgets/features/app_install_features_section.dart';
import 'widgets/guide/app_install_guide_section.dart';
import 'widgets/hero/app_install_hero_section.dart';
import 'widgets/stores/app_install_stores_section.dart';
import 'widgets/web_install_cta_section.dart';

class AppInstallView extends StatelessWidget {
  const AppInstallView({super.key});

  static const String routeName = 'install';

  @override
  Widget build(BuildContext context) {
    {
      return CustomScaffold(
        scroll: true,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: context.colorScheme.surfaceContainerLowest,
          elevation: 0,
        ),
        body: Column(
          spacing: 16.h,
          children: [
            if (kIsWeb) const WebInstallCtaSection(),
            const AppInstallHeroSection(),
            AppInstallStoresSection(),
            AppInstallGuideSection(),
            AppInstallFeaturesSection(),
            Banner468x60Ad(),
          ],
        ),
      );
    }
  }
}
