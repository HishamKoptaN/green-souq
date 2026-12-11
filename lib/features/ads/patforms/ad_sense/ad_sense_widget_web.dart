import 'dart:js_interop';
import 'dart:ui_web' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:web/web.dart' as web;

/// شريط إعلاني من Google AdSense للويب، متجاوب وصديق للمستخدم.
///
/// يستخدم وحدة إعلان حقيقية (`data-ad-slot`) مع `data-ad-format="auto"` و
/// `data-full-width-responsive="true"`. لا يحجب المحتوى ولا يفتح نوافذ منبثقة،
/// ويعيد الطلب داخل حاوية مستقلة. في وضع الاختبار (`adTest`) يطلب AdSense إعلانات
/// اختبار بدل إعلانات حقيقية.
class AdSenseWidget extends StatefulWidget {
  final String adClient;
  final String adSlot;
  final double minHeight;
  final bool adTest;
  final bool responsive;

  const AdSenseWidget({
    super.key,
    required this.adClient,
    required this.adSlot,
    this.minHeight = 90,
    this.adTest = false,
    this.responsive = true,
  });

  @override
  State<AdSenseWidget> createState() => _AdSenseWidgetState();
}

class _AdSenseWidgetState extends State<AdSenseWidget> {
  late String _viewTypeId;

  @override
  void initState() {
    super.initState();
    _viewTypeId =
        'adsense-view-${widget.adSlot}-${DateTime.now().millisecondsSinceEpoch}';
    ui.platformViewRegistry.registerViewFactory(_viewTypeId, (int viewId) {
      final adElement = web.document.createElement('ins') as web.HTMLElement
        ..className = 'adsbygoogle'
        ..style.display = 'block'
        ..style.width = '100%'
        ..style.minHeight = '${widget.minHeight}px'
        ..setAttribute('data-ad-client', widget.adClient)
        ..setAttribute('data-ad-slot', widget.adSlot);

      if (widget.responsive) {
        adElement
          ..setAttribute('data-ad-format', 'auto')
          ..setAttribute('data-full-width-responsive', 'true');
      }

      if (widget.adTest) {
        adElement.setAttribute('data-adtest', 'on');
      }

      final scriptElement = web.HTMLScriptElement()
        ..innerHTML = '(adsbygoogle = window.adsbygoogle || []).push({});'.toJS;

      final container = web.HTMLDivElement()
        ..style.width = '100%'
        ..append(adElement)
        ..append(scriptElement);

      return container;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: widget.minHeight),
      child: SizedBox(
        width: double.infinity,
        child: HtmlElementView(viewType: _viewTypeId),
      ),
    );
  }
}
