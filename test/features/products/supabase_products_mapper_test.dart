import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/products/data/datasources/supabase_products_data_source.dart';

void main() {
  test('maps a Supabase product row into the product model', () {
    final product = SupabaseProductsDataSource.mapProduct({
      'id': 5,
      'seller_id': 'uid-1',
      'name': 'طماطم',
      'description': 'طازجة',
    });

    expect(product.id, 5);
    expect(product.sellerId, 'uid-1'.hashCode);
    expect(product.name, 'طماطم');
    expect(product.description, 'طازجة');
  });

  test('defaults missing product fields safely', () {
    final product = SupabaseProductsDataSource.mapProduct({
      'id': 2,
      'seller_id': 'uid-2',
    });

    expect(product.name, '');
    expect(product.description, isNull);
  });
}
