import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'adsense_config.dart';
import 'patforms/ad_sense/ad_sense_widget.dart';

/// شريط إعلاني متجاوب وصديق للمستخدم على الويب عبر Google AdSense.
///
/// لا يعرض أي شيء خارج الويب، أو عند تعطيل الإعلانات، أو عند غياب معرّف الناشر/
/// معرّف الوحدة الإعلانية — فلا يحجب المحتوى ولا يظهر فراغ بديل. في وضع الاختبار
/// (`kAdSenseTestMode`) يطلب AdSense إعلانات اختبار بدل إعلانات حقيقية.
///
/// معرّف الوحدة [adSlot] يُمرَّر صراحةً أو عبر `--dart-define=ADSENSE_SLOT=...`.
class WebAdSenseBanner extends StatelessWidget {
  final String adSlot;
  final double minHeight;
  final EdgeInsets margin;

  const WebAdSenseBanner({
    super.key,
    this.adSlot = kAdSenseDefaultSlot,
    this.minHeight = 90,
    this.margin = const EdgeInsets.symmetric(vertical: 12),
  });

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb || !kAdSenseWebEnabled || kAdSenseClient.isEmpty) {
      return const SizedBox.shrink();
    }
    if (adSlot.isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: margin,
      child: AdSenseWidget(
        adClient: kAdSenseClient,
        adSlot: adSlot,
        minHeight: minHeight,
        adTest: kAdSenseTestMode,
      ),
    );
  }
}
