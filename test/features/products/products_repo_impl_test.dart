import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/products/data/repo_impl/products_repo_impl.dart';

void main() {
  test('all operations fail when Supabase is not configured', () async {
    final repo = ProductsRepoImpl();

    expect(await repo.getProducts(1), isA<Failure<dynamic>>());
    expect(await repo.addProduct(name: 'طماطم'), isA<Failure<dynamic>>());
    expect(await repo.getOrders(1), isA<Failure<dynamic>>());
    expect(
      await repo.updateOrderStatus(1, 'accepted'),
      isA<Failure<dynamic>>(),
    );
    expect(
      await repo.orderProduct(productId: 1, quantity: 2),
      isA<Failure<dynamic>>(),
    );
  });
}
