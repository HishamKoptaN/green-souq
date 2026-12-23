import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/widgets/forms/map_location_picker_field.dart';
import 'package:latlong2/latlong.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: child));
    },
  );
}

void main() {
  testWidgets('shows the placeholder when no location is selected', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(MapLocationPickerField(onLocationPicked: (_) {})),
    );

    expect(find.text('اختر موقع المحل على الخريطة'), findsOneWidget);
    expect(find.text('موقع المحل'), findsNothing);
  });

  testWidgets('treats a zero coordinate as no location', (tester) async {
    await tester.pumpWidget(
      wrap(
        MapLocationPickerField(
          selectedLocation: const LatLng(0, 0),
          onLocationPicked: (_) {},
        ),
      ),
    );

    expect(find.text('اختر موقع المحل على الخريطة'), findsOneWidget);
  });

  testWidgets('shows the formatted coordinates when a location exists', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        MapLocationPickerField(
          selectedLocation: const LatLng(30.0444, 31.2357),
          onLocationPicked: (_) {},
        ),
      ),
    );

    expect(find.text('موقع المحل'), findsOneWidget);
    expect(find.text('30.044400, 31.235700'), findsOneWidget);
  });
}
