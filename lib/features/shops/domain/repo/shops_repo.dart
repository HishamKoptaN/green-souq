import 'package:error_handler/error_handler.dart';

import '../entities/shops_res_entity.dart';

abstract class ShopsRepo {
  Stream<ShopsResEntity?> watch();
  Future<ExecuteGuard<void>> getShops({int? page, String? query});
  Future<ExecuteGuard<void>> show({required int id});
  Future<ExecuteGuard<void>> suggestShop({required Map<String, dynamic> body});
}
