import 'package:error_handler/error_handler.dart';
import 'package:injectable/injectable.dart';

import '../entities/product_entity.dart';
import '../entities/product_order_entity.dart';
import '../repo/products_repo.dart';

@singleton
class ProductsUseCases {
  ProductsUseCases(this.repo);

  final ProductsRepo repo;

  Future<ExecuteGuard<List<ProductEntity>>> getProducts(int userId) => repo.getProducts(userId);

  Future<ExecuteGuard<void>> addProduct({required String name, String? description}) =>
      repo.addProduct(name: name, description: description);

  Future<ExecuteGuard<List<ProductOrderEntity>>> getOrders(int productId) => repo.getOrders(productId);

  Future<ExecuteGuard<void>> updateOrderStatus(int orderId, String status, {String? reason}) =>
      repo.updateOrderStatus(orderId, status, reason: reason);

  Future<ExecuteGuard<void>> orderProduct({required int productId, required int quantity}) =>
      repo.orderProduct(productId: productId, quantity: quantity);
}
