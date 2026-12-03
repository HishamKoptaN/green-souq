import 'package:error_handler/error_handler.dart';

import '../entities/product_entity.dart';

abstract class ProductsRepo {
  Future<ExecuteGuard<List<ProductEntity>>> getProducts(int userId);
  Future<ExecuteGuard<void>> addProduct({required String name, String? description});
  Future<ExecuteGuard<void>> orderProduct({required int productId, required int quantity});
}
