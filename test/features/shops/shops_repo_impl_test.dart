import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/location/domain/repo/location_repo.dart';
import 'package:green/features/shops/data/datasources/shops_api.dart';
import 'package:green/features/shops/data/models/shop_model.dart';
import 'package:green/features/shops/data/models/shops_res_model.dart';
import 'package:green/features/shops/data/repo_impl/shops_repo_impl.dart';
import 'package:mocktail/mocktail.dart';

class _MockShopsApi extends Mock implements ShopsApi {}

class _MockLocationRepo extends Mock implements LocationRepo {}

void main() {
  late _MockShopsApi api;
  late _MockLocationRepo locationRepo;

  setUp(() {
    api = _MockShopsApi();
    locationRepo = _MockLocationRepo();
    when(() => locationRepo.watch()).thenAnswer((_) => const Stream.empty());
  });

  test('maps shops response and calls the API with the page', () async {
    when(
      () => api.getShops(
        page: any(named: 'page'),
        query: any(named: 'query'),
      ),
    ).thenAnswer(
      (_) async =>
          ShopsResModel(shops: const [ShopModel(id: 1, name: 'متجر الواحة')]),
    );

    final result = await ShopsRepoImpl(api, locationRepo).getShops(page: 1);

    expect(result.toString(), contains('success'));
    verify(() => api.getShops(page: 1, query: null)).called(1);
  });
}
