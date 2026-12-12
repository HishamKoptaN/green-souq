import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator_platform_interface/geolocator_platform_interface.dart';
import 'package:green/features/location/data/repo_impl/location_repo_impl.dart';
import 'package:latlong2/latlong.dart';

class _FakeGeolocatorPlatform extends GeolocatorPlatform {
  _FakeGeolocatorPlatform({
    required this.serviceEnabled,
    required this.permission,
    this.positions = const [],
    this.requestResult,
  });

  bool serviceEnabled;
  LocationPermission permission;
  LocationPermission? requestResult;
  List<Position> positions;
  int requestCount = 0;

  @override
  Future<bool> isLocationServiceEnabled() async => serviceEnabled;

  @override
  Future<LocationPermission> checkPermission() async => permission;

  @override
  Future<LocationPermission> requestPermission() async {
    requestCount++;
    return requestResult ?? permission;
  }

  @override
  Stream<Position> getPositionStream({LocationSettings? locationSettings}) =>
      Stream.fromIterable(positions);
}

Position _position(double latitude, double longitude) => Position(
  longitude: longitude,
  latitude: latitude,
  timestamp: DateTime(2026),
  accuracy: 0,
  altitude: 0,
  altitudeAccuracy: 0,
  heading: 0,
  headingAccuracy: 0,
  speed: 0,
  speedAccuracy: 0,
);

void main() {
  late _FakeGeolocatorPlatform platform;
  late LocationRepoImpl repo;

  setUp(() {
    platform = _FakeGeolocatorPlatform(
      serviceEnabled: true,
      permission: LocationPermission.whileInUse,
    );
    GeolocatorPlatform.instance = platform;
    repo = LocationRepoImpl();
  });

  test('watch emits a seeded empty location first', () async {
    final first = await repo.watch().first;

    expect(first, isNotNull);
    expect(first!.currentLocation, isNull);
  });

  test('getLocation fails when the location service is disabled', () async {
    platform.serviceEnabled = false;

    final result = await repo.getLocation();

    expect(result, isA<Failure<void>>());
  });

  test('getLocation fails when permission is denied forever', () async {
    platform.permission = LocationPermission.denied;
    platform.requestResult = LocationPermission.deniedForever;

    final result = await repo.getLocation();

    expect(platform.requestCount, 1);
    expect(result, isA<Failure<void>>());
  });

  test('getLocation requests permission then streams the position', () async {
    platform.permission = LocationPermission.denied;
    platform.requestResult = LocationPermission.whileInUse;
    platform.positions = [_position(30.0444, 31.2357)];

    final result = await repo.getLocation();

    expect(platform.requestCount, 1);
    expect(result, isA<Success<void>>());

    final located = await repo
        .watch()
        .firstWhere((entity) => entity?.currentLocation != null)
        .timeout(const Duration(seconds: 10));
    expect(located!.currentLocation, const LatLng(30.0444, 31.2357));
  });
}
