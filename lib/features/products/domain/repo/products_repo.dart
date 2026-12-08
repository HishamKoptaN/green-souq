import 'package:error_handler/error_handler.dart';

import '../entities/product_entity.dart';
import '../entities/product_order_entity.dart';

abstract class ProductsRepo {
  Future<ExecuteGuard<List<ProductEntity>>> getProducts(int userId);
  Future<ExecuteGuard<void>> addProduct({required String name, String? description});
  Future<ExecuteGuard<List<ProductOrderEntity>>> getOrders(int productId);
  Future<ExecuteGuard<void>> updateOrderStatus(int orderId, String status, {String? reason});
  Future<ExecuteGuard<void>> orderProduct({required int productId, required int quantity});
}
