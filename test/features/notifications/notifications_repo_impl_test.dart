import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/notifications/data/datasources/notifications_api.dart';
import 'package:green/features/notifications/data/repo_impl/notifications_repo_impl.dart';
import 'package:mocktail/mocktail.dart';

class MockNotificationsApi extends Mock implements NotificationsApi {}

void main() {
  late MockNotificationsApi api;

  setUp(() {
    api = MockNotificationsApi();
  });

  test('maps notification models into entities', () async {
    when(() => api.get()).thenAnswer(
      (_) async => [
        {'id': 1, 'title': 'عنوان', 'body': 'نص'},
      ],
    );

    final result = await NotificationsRepoImpl(api).getNotifications();

    result.maybeWhen(
      success: (data) {
        final notifications = data ?? [];
        expect(notifications, hasLength(1));
        expect(notifications.first.id, '1');
        expect(notifications.first.title, 'عنوان');
      },
      orElse: () {
        fail('expected success');
      },
    );
  });

  test('accepts a wrapped {data: [...]} response', () async {
    when(() => api.get()).thenAnswer(
      (_) async => {
        'data': [
          {'id': 2, 'title': 'عنوان2', 'body': 'نص2'},
        ],
      },
    );

    final result = await NotificationsRepoImpl(api).getNotifications();

    result.maybeWhen(
      success: (data) {
        expect(data, hasLength(1));
        expect(data?.first.id, '2');
      },
      orElse: () {
        fail('expected success');
      },
    );
  });

  test('surfaces the real error message when the API throws', () async {
    when(() => api.get()).thenThrow(Exception('boom'));

    final result = await NotificationsRepoImpl(api).getNotifications();

    result.maybeWhen(
      failure: (errorInfo) {
        expect(errorInfo.message, contains('boom'));
      },
      orElse: () {
        fail('expected failure');
      },
    );
  });

  test('markAsRead calls the API and returns success', () async {
    when(() => api.markAsRead(any())).thenAnswer((_) async {});

    final result = await NotificationsRepoImpl(api).markAsRead(id: '7');

    verify(() => api.markAsRead('7')).called(1);
    expect(result.toString(), contains('success'));
  });
  test('markAllAsRead calls the API and returns success', () async {
    when(() => api.markAllAsRead()).thenAnswer((_) async {});

    final result = await NotificationsRepoImpl(api).markAllAsRead();

    verify(() => api.markAllAsRead()).called(1);
    expect(result.toString(), contains('success'));
  });
}
