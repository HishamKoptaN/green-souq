import 'package:error_handler/error_handler.dart';
import 'package:green/core/config/supabase_config.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/entities/product_entity.dart';
import '../../domain/entities/product_order_entity.dart';
import '../../domain/repo/products_repo.dart';
import '../datasources/products_api.dart';
import '../datasources/supabase_orders_data_source.dart';
import '../datasources/supabase_products_data_source.dart';
import '../models/product_model.dart';

@LazySingleton(as: ProductsRepo)
class ProductsRepoImpl implements ProductsRepo {
  ProductsRepoImpl(this.api);

  final ProductsApi api;
  SupabaseOrdersDataSource? _supabaseDataSource;

  /// Supabase يُستخدم عند تمرير SUPABASE_URL / SUPABASE_ANON_KEY عبر dart-define.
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
      final res = productsSource != null
          ? await productsSource.getProducts()
          : await api.getProducts(userId);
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
      final productsSource = _supabaseProducts;
      if (productsSource != null) {
        await productsSource.addProduct(name: name, description: description);
        return const .success(data: null);
      }
      await api.addProduct({'name': name, 'description': description});
      return const .success(data: null);
    } catch (e) {
      return .failure(errorInfo: ErrorInfo(message: e.toString()));
    }
  }

  @override
  Future<ExecuteGuard<List<ProductOrderEntity>>> getOrders(int productId) async {
    try {
      final supabase = _supabase;
      final orders = supabase != null
          ? await supabase.getOrders(productId)
          : (await api.getOrders(productId)).data;
      return .success(
        data: orders.map((e) => ProductOrderEntity(id: e.id, productId: e.productId, userId: e.userId, quantity: e.quantity, status: e.status)).toList(),
      );
    } catch (e) {
      return .failure(errorInfo: ErrorInfo(message: e.toString()));
    }
  }

  @override
  Future<ExecuteGuard<void>> updateOrderStatus(int orderId, String status, {String? reason}) async {
    try {
      final supabase = _supabase;
      if (supabase != null) {
        await supabase.updateOrderStatus(orderId, status, reason: reason);
      } else {
        await api.updateOrderStatus(orderId, {'status': status, 'reason': reason});
      }
      return const .success(data: null);
    } catch (e) {
      return .failure(errorInfo: ErrorInfo(message: e.toString()));
    }
  }

  @override
  Future<ExecuteGuard<void>> orderProduct({required int productId, required int quantity}) async {
    try {
      final supabase = _supabase;
      if (supabase != null) {
        await supabase.orderProduct(productId: productId, quantity: quantity);
      } else {
        await api.orderProduct(productId, {'quantity': quantity});
      }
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
