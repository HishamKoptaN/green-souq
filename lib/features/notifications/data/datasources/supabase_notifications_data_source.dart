import 'package:firebase_auth/firebase_auth.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../../core/di/dependency_injection.dart';
import '../models/notification_model.dart';

/// مصدر بيانات الإشعارات عبر Supabase (الهوية لا يزال Firebase UID).
class SupabaseNotificationsDataSource {
  SupabaseNotificationsDataSource(this._client);

  final SupabaseClient _client;

  String get _uid => getIt<FirebaseAuth>().currentUser?.uid ?? 'anonymous';

  static const String _columns =
      'id,title,body,type,read_at,created_at,updated_at';

  Future<List<NotificationModel>> getNotifications() async {
    final rows = await _client
        .from('notifications')
        .select(_columns)
        .eq('user_id', _uid)
        .order('created_at', ascending: false);

    return rows
        .map((row) => mapNotification(Map<String, dynamic>.from(row)))
        .toList();
  }

  Future<void> markAsRead(String id) async {
    await _client.from('notifications').update({
      'read_at': DateTime.now().toUtc().toIso8601String(),
    }).eq('id', id).eq('user_id', _uid);
  }

  Future<void> markAllAsRead() async {
    await _client.from('notifications').update({
      'read_at': DateTime.now().toUtc().toIso8601String(),
    }).eq('user_id', _uid).isFilter('read_at', null);
  }

  /// بث فوري لتغييرات إشعارات المستخدم عبر Supabase Realtime.
  Stream<List<NotificationModel>> watchNotifications() {
    return _client
        .from('notifications')
        .stream(primaryKey: ['id'])
        .eq('user_id', _uid)
        .order('created_at')
        .map(
          (rows) => rows
              .map((row) => mapNotification(Map<String, dynamic>.from(row)))
              .toList(),
        );
  }

  /// تحويل صف Supabase إلى نموذج الإشعار المستخدم في الواجهة.
  static NotificationModel mapNotification(Map<String, dynamic> row) {
    return NotificationModel(
      id: (row['id'] as num?)?.toInt(),
      title: row['title'] as String?,
      body: row['body'] as String?,
      type: row['type'] as String?,
      readAt: row['read_at'] as String?,
      createdAt: row['created_at'] as String?,
      updatedAt: row['updated_at'] as String?,
    );
  }
}
