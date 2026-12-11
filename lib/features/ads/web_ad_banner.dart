import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'adsense_config.dart';
import 'patforms/ad_sense/ad_sense_widget.dart';
import 'patforms/adsterra_banner.dart';

/// مزوّد الإعلانات للويب.
enum WebAdProvider { auto, adSense, adsterra }

/// شريط إعلاني متجاوب وصديق للمستخدم على الويب.
///
/// يدعم **Google AdSense** كمنصة أساسية، مع **منصة ثانية** (Adsterra) بجانبها.
/// الدافع: موقع قد يكون قيد المراجعة في AdSense بعد؛ وضع `kAdSenseApproved=false`
/// يعتمد المنصة الثانية في الاختبار، بينما تبقى AdSense جاهزة للتفعيل بعد القبول.
///
/// لا يعرض أي شيء خارج الويب، أو عند التعطيل، أو عند غياب المفاتيح/الـ slots،
/// ولا يحجب المحتوى ولا يفتح نوافذ منبثقة. المفاتيح تُمرَّر صراحةً أو عبر
/// `--dart-define` (بلا أسرار مضمّنة في الكود).
class WebAdBanner extends StatelessWidget {
  final WebAdProvider provider;
  final EdgeInsets margin;

  /// --- Google AdSense ---
  final String adSenseSlot;

  /// --- Adsterra (المنصة الثانية للاختبار) ---
  final String adsterraKey;
  final int adsterraWidth;
  final int adsterraHeight;

  const WebAdBanner({
    super.key,
    this.provider = WebAdProvider.auto,
    this.margin = const EdgeInsets.symmetric(vertical: 12),
    this.adSenseSlot = kAdSenseDefaultSlot,
    this.adsterraKey = kAdsterraAdKey,
    this.adsterraWidth = 300,
    this.adsterraHeight = 250,
  });

  bool get _adSenseReady =>
      kAdSenseWebEnabled &&
      kAdSenseApproved &&
      kAdSenseClient.isNotEmpty &&
      adSenseSlot.isNotEmpty;

  bool get _adsterraReady => adsterraKey.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) return const SizedBox.shrink();

    Widget child = const SizedBox.shrink();

    switch (provider) {
      case WebAdProvider.adSense:
        if (_adSenseReady) child = _adSense();
        break;
      case WebAdProvider.adsterra:
        if (_adsterraReady) child = _adsterra();
        break;
      case WebAdProvider.auto:
        // AdSense أساسية بعد القبول، وإلا نعتمد المنصة الثانية في الاختبار.
        if (_adSenseReady) {
          child = _adSense();
        } else if (_adsterraReady) {
          child = _adsterra();
        }
        break;
    }

    if (child is SizedBox) return child;
    return Padding(padding: margin, child: child);
  }

  Widget _adSense() {
    return AdSenseWidget(
      adClient: kAdSenseClient,
      adSlot: adSenseSlot,
      adTest: kAdSenseTestMode,
    );
  }

  Widget _adsterra() {
    return AdsterraBannerWidget(
      adKey: adsterraKey,
      width: adsterraWidth,
      height: adsterraHeight,
    );
  }
}
