import 'package:green/core/config/supabase_config.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/product_model.dart';
import '../models/products_res_model.dart';

/// مصدر بيانات المنتجات عبر Supabase (الهوية Supabase Auth).
class SupabaseProductsDataSource {
  SupabaseProductsDataSource(this._client);

  final SupabaseClient _client;

  static const String _columns = 'id,seller_id,name,description';

  Future<ProductsResModel> getProducts() async {
    final uid = SupabaseConfig.currentUserId;
    var query = _client.from('products').select(_columns);
    if (uid != null) {
      query = query.eq('seller_id', uid);
    }
    final rows = await query.order('created_at', ascending: false);
    return ProductsResModel(
      data: rows
          .map((row) => mapProduct(Map<String, dynamic>.from(row)))
          .toList(),
    );
  }

  Future<void> addProduct({required String name, String? description}) async {
    await _client.from('products').insert({
      'seller_id': SupabaseConfig.currentUserId ?? 'anonymous',
      'name': name,
      'description': description,
    });
  }

  /// تحويل صف Supabase إلى نموذج المنتج المستخدم في الواجهة.
  static ProductModel mapProduct(Map<String, dynamic> row) {
    final sellerId = row['seller_id'];
    return ProductModel(
      id: (row['id'] as num).toInt(),
      sellerId: sellerId is num
          ? sellerId.toInt()
          : (sellerId?.toString().hashCode ?? 0),
      name: row['name'] as String? ?? '',
      description: row['description'] as String?,
    );
  }
}
