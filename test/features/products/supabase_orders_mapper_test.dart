import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/products/data/datasources/supabase_orders_data_source.dart';

void main() {
  test('maps a Supabase order row into the order model used by the UI', () {
    final order = SupabaseOrdersDataSource.mapOrder({
      'id': 7,
      'product_id': 3,
      'buyer_id': 'uid-1',
      'quantity': 2,
      'status': 'accepted',
    });

    expect(order.id, 7);
    expect(order.productId, 3);
    expect(order.userId, 'uid-1'.hashCode);
    expect(order.quantity, 2);
    expect(order.status, 'accepted');
  });

  test('falls back to requested when status is missing', () {
    final order = SupabaseOrdersDataSource.mapOrder({
      'id': 1,
      'product_id': 2,
      'buyer_id': 'uid-2',
      'quantity': 1,
    });

    expect(order.status, 'requested');
  });
}
