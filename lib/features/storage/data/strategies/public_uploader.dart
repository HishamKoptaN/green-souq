import 'package:dio/dio.dart';
import 'package:error_handler/error_handler.dart';
import 'package:injectable/injectable.dart';

import 'upload_strategy.dart';
import '../../domain/entities/upload_req_entity.dart';

/// Uploads the file to the pre-signed URL the API returns
/// (`POST /api/user/.../presigned`), so no Laravel upload route is used.
@Named('public')
@Injectable(as: UploadStrategy)
class PublicUploader implements UploadStrategy {
  final Dio _dio;

  PublicUploader(this._dio);

  @override
  Future<ExecuteGuard<String?>> upload({
    required UploadReqEntity uploadReq,
    void Function(int count, int total)? onProgress,
  }) async {
    try {
      final uploadUrl = uploadReq.uploadUrl ?? '';
      if (uploadUrl.isEmpty) {
        return const .failure(
          errorInfo: ErrorInfo(message: 'رابط الرفع غير متوفر'),
        );
      }
      final int fileLength = await uploadReq.file.length();
      await _dio.put(
        uploadUrl,
        data: uploadReq.file.openRead(),
        options: Options(
          headers: {
            'Content-Type': uploadReq.contentType,
            'Content-Length': fileLength,
            'Accept': '*/*',
          },
        ),
        onSendProgress: (sent, total) {
          if (onProgress != null && total > 0) {
            onProgress(sent, total);
          }
        },
      );
      return .success(data: uploadUrl);
    } catch (e) {
      return const .failure(errorInfo: ErrorInfo());
    }
  }
}
