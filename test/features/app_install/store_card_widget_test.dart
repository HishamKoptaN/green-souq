import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/app_install/present/views/widgets/stores/store_card_widget.dart';

void main() {
  testWidgets('renders store details and calls the notify callback', (tester) async {
    var notified = false;
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return MaterialApp(
            home: Scaffold(
              body: StoreCardWidget(
                title: 'Google Play',
                subtitle: 'متجر التطبيقات',
                statusText: 'متاح',
                buttonText: 'activar notificación',
                isNotified: false,
                onNotify: () => notified = true,
                icon: const Icon(Icons.store),
              ),
            ),
          );
        },
      ),
    );

    expect(find.text('Google Play'), findsOneWidget);
    expect(find.text('متاح'), findsOneWidget);
    await tester.tap(find.text('activar notificación'));
    await tester.pump();
    expect(notified, isTrue);
  });
}
