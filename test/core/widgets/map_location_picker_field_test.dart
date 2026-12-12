import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/widgets/forms/map_location_picker_field.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(
        home: Scaffold(body: SingleChildScrollView(child: child)),
      );
    },
  );
}

void main() {
  testWidgets('opens the map picker and returns the default center', (
    tester,
  ) async {
    final picked = <LatLng>[];

    await tester.pumpWidget(
      _wrap(MapLocationPickerField(onLocationPicked: picked.add)),
    );
    await tester.pump();

    expect(find.byIcon(Icons.location_on_outlined), findsOneWidget);

    await tester.tap(find.byType(MapLocationPickerField));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.byType(FlutterMap), findsOneWidget);
    expect(find.text('اختر موقع المحل'), findsOneWidget);

    await tester.tap(find.byKey(const Key('confirm_location_button')));
    await tester.pumpAndSettle(
      const Duration(milliseconds: 100),
      EnginePhase.sendSemanticsUpdate,
      const Duration(seconds: 10),
    );

    expect(picked, hasLength(1));
    expect(picked.single, const LatLng(30.0444, 31.2357));
  });
}
