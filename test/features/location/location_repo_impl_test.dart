import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/location/data/repo_impl/location_repo_impl.dart';

void main() {
  test('watch emits the seeded empty location', () async {
    final repo = LocationRepoImpl();

    final value = await repo.watch().first;

    expect(value, isNotNull);
    expect(value?.currentLocation, isNull);
  });
}
