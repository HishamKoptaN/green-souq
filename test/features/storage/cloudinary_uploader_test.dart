import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/storage/data/strategies/cloudinary_uploader.dart';
import 'package:green/features/storage/domain/entities/upload_req_entity.dart';

class _CapturingAdapter implements HttpClientAdapter {
  RequestOptions? captured;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    captured = options;
    return ResponseBody.fromString(
      '{"secure_url":"https://res.cloudinary.com/demo/image/upload/v1/avatars/a.png"}',
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('marks the cloudinary upload request to skip platform auth', () async {
    final dio = Dio();
    final adapter = _CapturingAdapter();
    dio.httpClientAdapter = adapter;

    final result = await CloudinaryUploader(dio).upload(
      uploadReq: UploadReqEntity(
        disk: 'cloudinary',
        file: File('data:image/png;base64,AQID'),
        uploadUrl: 'https://api.cloudinary.com/v1_1/demo/image/upload',
        filePath: 'avatars',
      ),
    );

    expect(adapter.captured?.extra['skipAuth'], isTrue);
    final form = adapter.captured?.data as FormData;
    expect(form.fields.firstWhere((f) => f.key == 'folder').value, contains('/dev/'));
    expect(
      form.fields.firstWhere((f) => f.key == 'asset_folder').value,
      contains('/dev/'),
    );
    expect(
      result,
      isA<Success<String?>>().having(
        (s) => s.data,
        'data',
        endsWith('avatars/a.png'),
      ),
    );
  });

  test('returns a failure when cloudinary responds without a url', () async {
    final dio = Dio();
    dio.httpClientAdapter = _NoUrlAdapter();

    final result = await CloudinaryUploader(dio).upload(
      uploadReq: UploadReqEntity(
        disk: 'cloudinary',
        file: File('data:image/png;base64,AQID'),
        uploadUrl: 'https://api.cloudinary.com/v1_1/demo/image/upload',
        filePath: 'avatars',
      ),
    );

    expect(result, isA<Failure<String?>>());
  });
}

class _NoUrlAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    return ResponseBody.fromString('{"public_id":"x"}', 200, headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    });
  }

  @override
  void close({bool force = false}) {}
}
