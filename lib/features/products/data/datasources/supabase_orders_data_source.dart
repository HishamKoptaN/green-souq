import 'package:firebase_auth/firebase_auth.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../../core/di/dependency_injection.dart';
import '../models/product_order_model.dart';

/// مصدر بيانات طلبات المنتجات عبر Supabase (الهوية لا يزال Firebase UID).
class SupabaseOrdersDataSource {
  SupabaseOrdersDataSource(this._client);

  final SupabaseClient _client;

  String get _uid => getIt<FirebaseAuth>().currentUser?.uid ?? 'anonymous';

  static const String _columns =
      'id,product_id,buyer_id,seller_id,quantity,status,reason,created_at';

  Future<List<ProductOrderModel>> getOrders(int productId) async {
    final rows = await _client
        .from('product_orders')
        .select(_columns)
        .eq('product_id', productId)
        .order('created_at', ascending: false);

    return rows.map((row) => mapOrder(Map<String, dynamic>.from(row))).toList();
  }

  Future<void> updateOrderStatus(
    int orderId,
    String status, {
    String? reason,
  }) async {
    await _client.from('product_orders').update({
      'status': status,
      'reason': reason,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    }).eq('id', orderId);
  }

  Future<void> orderProduct({
    required int productId,
    required int quantity,
  }) async {
    await _client.from('product_orders').insert({
      'product_id': productId,
      'buyer_id': _uid,
      'quantity': quantity,
      'status': 'requested',
    });
  }

  /// تحويل صف Supabase إلى نموذج الطلب المستخدم في الواجهة.
  static ProductOrderModel mapOrder(Map<String, dynamic> row) {
    return ProductOrderModel(
      id: (row['id'] as num).toInt(),
      productId: (row['product_id'] as num).toInt(),
      userId: (row['buyer_id'] as String?)?.hashCode ?? 0,
      quantity: (row['quantity'] as num).toInt(),
      status: row['status'] as String? ?? 'requested',
    );
  }
}
