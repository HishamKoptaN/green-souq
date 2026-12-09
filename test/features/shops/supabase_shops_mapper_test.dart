import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/shops/data/datasources/supabase_shops_data_source.dart';

void main() {
  test('maps a Supabase profile row into the shop model', () {
    final shop = SupabaseShopsDataSource.mapShop({
      'user_id': 'uid-1',
      'name': 'محل زراعي',
      'username': 'farm_shop',
      'user_type': 'shop',
      'phone': '01000000000',
      'address': 'القاهرة',
      'latitude': '30.04',
      'longitude': '31.23',
    });

    expect(shop.id, 'uid-1'.hashCode);
    expect(shop.name, 'محل زراعي');
    expect(shop.userType, 'shop');
    expect(shop.latitude, '30.04');
  });

  test('defaults missing shop fields safely', () {
    final shop = SupabaseShopsDataSource.mapShop({'user_id': 'uid-2'});

    expect(shop.name, isNull);
    expect(shop.rating, 0);
    expect(shop.ratingsCount, 0);
  });
}
