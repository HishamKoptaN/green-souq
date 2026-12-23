import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/utils/api_error_details.dart';

DioException badResponse(Object? data, {int statusCode = 400}) {
  final options = RequestOptions(path: '/test');
  return DioException(
    requestOptions: options,
    type: DioExceptionType.badResponse,
    response: Response<Object?>(
      requestOptions: options,
      statusCode: statusCode,
      data: data,
    ),
  );
}

void main() {
  group('extractErrorDetails', () {
    test('returns empty for null', () {
      expect(extractErrorDetails(null), '');
    });

    test('returns plain strings as is', () {
      expect(extractErrorDetails('خطأ'), 'خطأ');
    });

    test('joins list entries with an Arabic comma', () {
      expect(
        extractErrorDetails(['أول', '', 'ثاني']),
        'أول، ثاني',
      );
    });

    test('expands maps into key value pairs', () {
      expect(
        extractErrorDetails({
          'email': ['مطلوب', 'غير صالح'],
          'phone': 'قصير',
        }),
        'email: مطلوب، غير صالح؛ phone: قصير',
      );
    });

    test('drops map entries without a value', () {
      expect(extractErrorDetails({'email': null}), '');
    });

    test('falls back to toString for other values', () {
      expect(extractErrorDetails(42), '42');
    });
  });

  group('mapApiError', () {
    test('prefers the errors details over the server message', () {
      final info = mapApiError(
        badResponse({
          'message': 'Server Error',
          'errors': {'email': 'مطلوب'},
        }),
      );

      expect(info.message, 'email: مطلوب');
      expect(info.reportToCrashlytics, isFalse);
    });

    test('appends a meaningful server message to the details', () {
      final info = mapApiError(
        badResponse({
          'message': 'فشل التحقق',
          'errors': {'email': 'مطلوب'},
        }),
      );

      expect(info.message, 'email: مطلوب — فشل التحقق');
    });

    test('uses the server message alone when there are no details', () {
      final info = mapApiError(badResponse({'message': 'فشل التحقق'}));
      expect(info.message, 'فشل التحقق');
    });

    test('falls back to a client message for 4xx without details', () {
      final info = mapApiError(badResponse(<String, dynamic>{}, statusCode: 422));
      expect(info.message, contains('تعذّر'));
      expect(info.reportToCrashlytics, isFalse);
    });

    test('falls back to a server message and reports 5xx', () {
      final info = mapApiError(badResponse(<String, dynamic>{}, statusCode: 500));
      expect(info.message, contains('الخادم'));
      expect(info.reportToCrashlytics, isTrue);
    });

    test('ignores a non map response body', () {
      final info = mapApiError(badResponse('plain text', statusCode: 503));
      expect(info.message, contains('الخادم'));
    });
  });
}
