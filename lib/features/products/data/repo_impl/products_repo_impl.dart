import 'package:error_handler/error_handler.dart';
import 'package:green/core/config/supabase_config.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/entities/product_entity.dart';
import '../../domain/entities/product_order_entity.dart';
import '../../domain/repo/products_repo.dart';
import '../datasources/supabase_orders_data_source.dart';
import '../datasources/supabase_products_data_source.dart';
import '../models/product_model.dart';

@LazySingleton(as: ProductsRepo)
class ProductsRepoImpl implements ProductsRepo {
  ProductsRepoImpl();

  SupabaseOrdersDataSource? _supabaseDataSource;

  /// مصدر بيانات Supabase (الافتراضي في كل البيئات المنشورة).
  SupabaseOrdersDataSource? get _supabase {
    if (!SupabaseConfig.isConfigured) {
      return null;
    }
    return _supabaseDataSource ??= SupabaseOrdersDataSource(
      Supabase.instance.client,
    );
  }

  SupabaseProductsDataSource? get _supabaseProducts {
    if (_supabase == null) return null;
    return SupabaseProductsDataSource(Supabase.instance.client);
  }

  @override
  Future<ExecuteGuard<List<ProductEntity>>> getProducts(int userId) async {
    try {
      final productsSource = _supabaseProducts;
      if (productsSource == null) {
        throw StateError('Supabase is not configured');
      }
      final res = await productsSource.getProducts();
      return .success(data: res.data.map((e) => _toEntity(e)).toList());
    } catch (e) {
      return .failure(errorInfo: ErrorInfo(message: e.toString()));
    }
  }

  @override
  Future<ExecuteGuard<void>> addProduct({
    required String name,
    String? description,
  }) async {
    try {
      final productsSource = _supabaseProducts;
      if (productsSource == null) {
        throw StateError('Supabase is not configured');
      }
      await productsSource.addProduct(name: name, description: description);
      return const .success(data: null);
    } catch (e) {
      return .failure(errorInfo: ErrorInfo(message: e.toString()));
    }
  }

  @override
  Future<ExecuteGuard<List<ProductOrderEntity>>> getOrders(
    int productId,
  ) async {
    try {
      final supabase = _supabase;
      if (supabase == null) {
        throw StateError('Supabase is not configured');
      }
      final orders = await supabase.getOrders(productId);
      return .success(
        data: orders
            .map(
              (e) => ProductOrderEntity(
                id: e.id,
                productId: e.productId,
                userId: e.userId,
                quantity: e.quantity,
                status: e.status,
              ),
            )
            .toList(),
      );
    } catch (e) {
      return .failure(errorInfo: ErrorInfo(message: e.toString()));
    }
  }

  @override
  Future<ExecuteGuard<void>> updateOrderStatus(
    int orderId,
    String status, {
    String? reason,
  }) async {
    try {
      final supabase = _supabase;
      if (supabase == null) {
        throw StateError('Supabase is not configured');
      }
      await supabase.updateOrderStatus(orderId, status, reason: reason);
      return const .success(data: null);
    } catch (e) {
      return .failure(errorInfo: ErrorInfo(message: e.toString()));
    }
  }

  @override
  Future<ExecuteGuard<void>> orderProduct({
    required int productId,
    required int quantity,
  }) async {
    try {
      final supabase = _supabase;
      if (supabase == null) {
        throw StateError('Supabase is not configured');
      }
      await supabase.orderProduct(productId: productId, quantity: quantity);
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
