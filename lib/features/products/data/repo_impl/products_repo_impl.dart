import 'package:error_handler/error_handler.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/product_entity.dart';
import '../../domain/entities/product_order_entity.dart';
import '../../domain/repo/products_repo.dart';
import '../datasources/products_api.dart';
import '../models/product_model.dart';

@LazySingleton(as: ProductsRepo)
class ProductsRepoImpl implements ProductsRepo {
  ProductsRepoImpl(this.api);

  final ProductsApi api;

  @override
  Future<ExecuteGuard<List<ProductEntity>>> getProducts(int userId) async {
    try {
      final res = await api.getProducts(userId);
      return .success(
        data: res.data.map((e) => _toEntity(e)).toList(),
      );
    } catch (e) {
      return .failure(errorInfo: ErrorInfo(message: e.toString()));
    }
  }

  @override
  Future<ExecuteGuard<void>> addProduct({required String name, String? description}) async {
    try {
      await api.addProduct({'name': name, 'description': description});
      return const .success(data: null);
    } catch (e) {
      return .failure(errorInfo: ErrorInfo(message: e.toString()));
    }
  }

  @override
  Future<ExecuteGuard<List<ProductOrderEntity>>> getOrders(int productId) async {
    try {
      final res = await api.getOrders(productId);
      return .success(
        data: res.data.map((e) => ProductOrderEntity(id: e.id, productId: e.productId, userId: e.userId, quantity: e.quantity, status: e.status)).toList(),
      );
    } catch (e) {
      return .failure(errorInfo: ErrorInfo(message: e.toString()));
    }
  }

  @override
  Future<ExecuteGuard<void>> updateOrderStatus(int orderId, String status, {String? reason}) async {
    try {
      await api.updateOrderStatus(orderId, {'status': status, 'reason': reason});
      return const .success(data: null);
    } catch (e) {
      return .failure(errorInfo: ErrorInfo(message: e.toString()));
    }
  }

  @override
  Future<ExecuteGuard<void>> orderProduct({required int productId, required int quantity}) async {
    try {
      await api.orderProduct(productId, {'quantity': quantity});
      return const .success(data: null);
    } catch (e) {
      return .failure(errorInfo: ErrorInfo(message: e.toString()));
    }
  }

  ProductEntity _toEntity(ProductModel e) {
    return ProductEntity(
      id: e.id,
      sellerId: e.sellerId,
      name: e.name,
      description: e.description,
    );
  }
}
