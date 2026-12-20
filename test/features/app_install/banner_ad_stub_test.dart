import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/app_install/present/views/widgets/ads/banner_468x60_ad_stub.dart';

void main() {
  testWidgets('renders the banner ad stub as an empty box', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: Banner468x60Ad())),
    );

    expect(find.byType(Banner468x60Ad), findsOneWidget);
    expect(find.byType(SizedBox), findsOneWidget);
  });

  testWidgets('renders the adsense in-feed stub as an empty box', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: AdSenseInFeedWidget(adSlot: 'slot-1')),
      ),
    );

    expect(find.byType(AdSenseInFeedWidget), findsOneWidget);
    expect(find.byType(SizedBox), findsOneWidget);
  });
}
