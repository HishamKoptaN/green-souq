import 'package:dio/dio.dart';
import 'package:error_handler/error_handler.dart';
import 'package:green/config/env_config.dart';
import 'package:injectable/injectable.dart';

import 'upload_strategy.dart';
import '../../domain/entities/upload_req_entity.dart';

@Named('cloudinary')
@Injectable(as: UploadStrategy)
class CloudinaryUploader implements UploadStrategy {
  final Dio _dio;
  CloudinaryUploader(this._dio);

  @override
  Future<ExecuteGuard<void>> upload({
    required UploadReqEntity uploadReq,
    void Function(int sent, int total)? onProgress,
  }) async {
    try {
      final filePath = uploadReq.file.path;
      final preset = EnvConfig.config.cloudinaryUploadPreset;
      final isSigned = (uploadReq.signature ?? '').isNotEmpty;
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(
          filePath,
          filename: filePath.split('/').last,
        ),
        if (isSigned) ...{
          'folder': uploadReq.filePath,
          'public_id': uploadReq.publicId,
          'overwrite': uploadReq.overwrite,
          'timestamp': uploadReq.timestamp,
          'api_key': uploadReq.apiKey,
          'signature': uploadReq.signature,
        } else if (preset.isNotEmpty) ...{
          'upload_preset': preset,
          if ((uploadReq.filePath ?? '').isNotEmpty)
            'folder': uploadReq.filePath,
        },
      });
      final cloudName = EnvConfig.config.cloudinaryCloudName;
      final url = (uploadReq.uploadUrl ?? '').isNotEmpty
          ? uploadReq.uploadUrl!
          : 'https://api.cloudinary.com/v1_1/$cloudName/image/upload';
      await _dio.post(
        url,
        data: formData,
        onSendProgress: (sent, total) {
          if (onProgress != null && total > 0) {
            onProgress(sent, total);
          }
        },
      );
      return const .success(data: null);
    } catch (e) {
      return .failure(errorInfo: ErrorInfo());
    }
  }
}
