import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/location/domain/entities/location_entity.dart';
import 'package:green/features/location/domain/repo/location_repo.dart';
import 'package:green/features/location/domain/usecases/location_use_cases.dart';
import 'package:latlong2/latlong.dart';
import 'package:mocktail/mocktail.dart';

class _MockLocationRepo extends Mock implements LocationRepo {}

void main() {
  late _MockLocationRepo repo;

  setUp(() {
    repo = _MockLocationRepo();
  });

  test('watch delegates to the repository stream', () async {
    const entity = LocationEntity();
    when(() => repo.watch()).thenAnswer((_) => Stream.value(entity));

    final stream = LocationUseCases(repo).watch();

    expect(await stream.first, entity);
  });

  test('getLocation delegates to the repository', () async {
    when(() => repo.getLocation()).thenAnswer(
      (_) async => const ExecuteGuard.success(data: null),
    );

    await LocationUseCases(repo).getLocation();

    verify(() => repo.getLocation()).called(1);
  });

  test('getPlaceName delegates to the repository', () async {
    const point = LatLng(30.0, 31.0);
    when(() => repo.getPlaceName(point)).thenAnswer((_) async => 'القاهرة');

    final name = await LocationUseCases(repo).getPlaceName(point);

    expect(name, 'القاهرة');
  });
}
