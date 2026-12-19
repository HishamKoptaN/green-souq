import 'package:dio/dio.dart';
import 'package:error_handler/error_handler.dart';
import 'package:flutter/foundation.dart';
import 'package:green/config/env_config.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

import 'upload_strategy.dart';
import '../../domain/entities/upload_req_entity.dart';

/// يضيف تحويلات العرض المثالية إلى رابط Cloudinary دون تعديل الملف الأصلي.
String cloudinaryDisplayUrl(String url, {int width = 400}) {
  const marker = '/image/upload/';
  if (!url.contains(marker)) return url;
  return url.replaceFirst(marker, '/image/upload/f_auto,q_auto,w_$width/');
}

String? _extractUrlFromString(String? value) {
  if (value == null || value.isEmpty) return null;
  final match = RegExp(r'"secure_url"\s*:\s*"([^"]+)"').firstMatch(value);
  return match?.group(1);
}

@Named('cloudinary')
@Injectable(as: UploadStrategy)
class CloudinaryUploader implements UploadStrategy {
  final Dio _dio;
  CloudinaryUploader(this._dio);

  @override
  Future<ExecuteGuard<String?>> upload({
    required UploadReqEntity uploadReq,
    void Function(int sent, int total)? onProgress,
  }) async {
    try {
      final filePath = uploadReq.file.path;
      final preset = EnvConfig.config.cloudinaryUploadPreset;
      final isSigned = (uploadReq.signature ?? '').isNotEmpty;
      // على الويب يكون المسار blob:/http:؛ نجلب البايتات بدل File.
      final isRemote = kIsWeb || filePath.startsWith('blob:') || filePath.startsWith('http');
      final filename = filePath.split(RegExp(r'[/?#]')).last;
      final MultipartFile multipart = isRemote
          ? MultipartFile.fromBytes(
              (await http.get(Uri.parse(filePath))).bodyBytes,
              filename: filename.isEmpty ? 'upload.jpg' : filename,
            )
          : await MultipartFile.fromFile(filePath, filename: filename);
      final formData = FormData.fromMap({
        'file': multipart,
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
      final response = await _dio.post(
        url,
        data: formData,
        onSendProgress: (sent, total) {
          if (onProgress != null && total > 0) {
            onProgress(sent, total);
          }
        },
      );
      final data = response.data;
      final map = data is Map
          ? data
          : data is String
              ? null
              : null;
      final rawUrl = map != null
          ? (map['secure_url'] ?? map['url'])?.toString()
          : _extractUrlFromString(data?.toString());
      if (rawUrl == null || rawUrl.isEmpty) {
        return .failure(
          errorInfo: ErrorInfo(message: 'Cloudinary upload returned no URL'),
        );
      }
      return .success(data: cloudinaryDisplayUrl(rawUrl));
    } catch (e) {
      return .failure(errorInfo: ErrorInfo(message: e.toString()));
    }
  }
}
