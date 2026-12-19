import 'package:error_handler/error_handler.dart';

import '../../domain/entities/upload_req_entity.dart';

abstract class StorageRepo {
  Future<ExecuteGuard<String?>> upload({required UploadReqEntity uploadReq});
}
