import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../config/supabase_config.dart';
import '../../utils/services/auth_storage_service.dart';

@singleton
class AuthInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // الطلبات الخارجية (مثل الرفع إلى Cloudinary) لا ترسل توكن المنصة:
    // المتصفح يرفضها بسبب CORS لأنها لا تسمح بترويسة Authorization.
    if (options.extra['skipAuth'] == true) {
      return handler.next(options);
    }
    // الاعتماد هو access token لجلسة Supabase الحالية عند توفرها،
    // وإلا التوكن المخزّن محلياً.
    String? token;
    if (SupabaseConfig.isConfigured) {
      token = Supabase.instance.client.auth.currentSession?.accessToken;
    }
    token ??= await AuthStorageService.getJwtToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    return handler.next(options);
  }
}

@singleton
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    log('Request[${options.method}] => PATH: ${options.path}');
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    log('Response[${response.statusCode}]: ${response.data}');
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    log('Error[${err.response?.statusCode}]: ${err.message}');
    super.onError(err, handler);
  }
}
