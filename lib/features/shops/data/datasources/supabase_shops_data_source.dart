import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/models/meta_model.dart';
import '../models/shop_model.dart';
import '../models/shops_res_model.dart';

/// مصدر بيانات المتاجر عبر Supabase (تعتمد على جدول profiles).
class SupabaseShopsDataSource {
  SupabaseShopsDataSource(this._client);

  final SupabaseClient _client;
  static const int pageSize = 15;

  static const String _columns =
      'user_id,name,username,user_type,phone,address,latitude,longitude';

  Future<ShopsResModel> getShops({int? page, String? query}) async {
    final currentPage = page ?? 1;
    var request = _client
        .from('profiles')
        .select(_columns)
        .inFilter('user_type', ['shop', 'farmer']);
    final search = query?.trim() ?? '';
    if (search.isNotEmpty) {
      request = request.ilike('name', '%$search%');
    }
    final rows = await request
        .order('name')
        .range(
          (currentPage - 1) * pageSize,
          currentPage * pageSize - 1,
        );

    final shops = rows
        .map((row) => mapShop(Map<String, dynamic>.from(row)))
        .toList();

    return ShopsResModel(
      shops: shops,
      meta: MetaModel(
        currentPage: currentPage,
        perPage: pageSize,
        hasNextPage: shops.length == pageSize,
        hasPreviousPage: currentPage > 1,
      ),
    );
  }

  /// تحويل صف Supabase إلى نموذج المتجر المستخدم في الواجهة.
  static ShopModel mapShop(Map<String, dynamic> row) {
    final userId = row['user_id'] as String?;
    return ShopModel(
      id: userId?.hashCode ?? 0,
      name: row['name'] as String?,
      username: row['username'] as String?,
      userType: row['user_type'] as String?,
      phone: row['phone'] as String?,
      address: row['address'] as String?,
      latitude: row['latitude']?.toString(),
      longitude: row['longitude']?.toString(),
    );
  }
}
