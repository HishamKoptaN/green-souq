import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/di/dio/interceptor.dart';

void main() {
  test('adds no authorization header when skipAuth is set', () async {
    final options = RequestOptions(
      path: 'https://api.cloudinary.com/v1_1/demo/image/upload',
      extra: {'skipAuth': true},
    );
    final handler = RequestInterceptorHandler();

    await AuthInterceptor().onRequest(options, handler);

    expect(options.headers.containsKey('Authorization'), isFalse);
  });
}
