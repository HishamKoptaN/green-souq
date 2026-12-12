import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/di/dependency_injection.dart';
import 'package:green/features/location/pick_location_view.dart';
import 'package:green/features/location/present/bloc/location_bloc.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockLocationBloc extends Mock implements LocationBloc {}

Widget _wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: child);
    },
  );
}

void main() {
  late _MockLocationBloc locationBloc;

  setUpAll(() {
    registerFallbackValue(const LocationEvent.selectPoint(point: LatLng(0, 0)));
  });

  setUp(() {
    locationBloc = _MockLocationBloc();
    when(() => locationBloc.state).thenReturn(const LocationState.loaded());
    when(() => locationBloc.stream)
        .thenAnswer((_) => Stream.value(const LocationState.loaded()));
    if (getIt.isRegistered<LocationBloc>()) {
      getIt.unregister<LocationBloc>();
    }
    getIt.registerSingleton<LocationBloc>(locationBloc);
  });

  tearDown(() async {
    if (getIt.isRegistered<LocationBloc>()) {
      await getIt.unregister<LocationBloc>(disposingFunction: (_) async {});
    }
  });

  testWidgets('renders the map for the loaded location', (tester) async {
    await tester.pumpWidget(_wrap(PickLocationView()));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byType(FlutterMap), findsOneWidget);
  });
}
