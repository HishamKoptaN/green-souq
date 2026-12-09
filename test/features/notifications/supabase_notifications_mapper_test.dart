import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/notifications/data/datasources/supabase_notifications_data_source.dart';

void main() {
  test('maps a Supabase notification row into the notification model', () {
    final model = SupabaseNotificationsDataSource.mapNotification({
      'id': 11,
      'title': 'طلب جديد',
      'body': 'لديك طلب على محصولك',
      'type': 'order',
      'read_at': null,
      'created_at': '2026-12-05T10:00:00Z',
      'updated_at': '2026-12-05T10:00:00Z',
    });

    expect(model.id, 11);
    expect(model.title, 'طلب جديد');
    expect(model.body, 'لديك طلب على محصولك');
    expect(model.type, 'order');
    expect(model.readAt, isNull);
  });

  test('keeps the read timestamp when the notification was read', () {
    final model = SupabaseNotificationsDataSource.mapNotification({
      'id': 12,
      'title': 'تم الشحن',
      'body': 'طلبك في الطريق',
      'read_at': '2026-12-06T09:30:00Z',
    });

    expect(model.readAt, '2026-12-06T09:30:00Z');
  });
}
