import 'package:error_handler/error_handler.dart';

import '../../domain/entities/upload_req_entity.dart';

abstract class UploadStrategy {
  /// يرفع الملف ويعيد رابط الملف العام عند توفره (مثل secure_url في Cloudinary).
  Future<ExecuteGuard<String?>> upload({
    required UploadReqEntity uploadReq,
    Function(int sent, int total)? onProgress,
  });
}
