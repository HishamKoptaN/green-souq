import 'package:injectable/injectable.dart';

import 'package:error_handler/error_handler.dart';
import 'package:green/core/config/supabase_config.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/entities/notification_entity.dart';
import '../../domain/repo/notifications_repo.dart';
import '../datasources/notifications_api.dart';
import '../datasources/supabase_notifications_data_source.dart';
import '../mappers/notification_mapper.dart';
import '../models/notification_model.dart';

@LazySingleton(as: NotificationsRepo)
class NotificationsRepoImpl implements NotificationsRepo {
  final NotificationsApi api;
  NotificationsRepoImpl(this.api);
  SupabaseNotificationsDataSource? _supabaseDataSource;

  /// Supabase يُستخدم عند تمرير SUPABASE_URL / SUPABASE_ANON_KEY عبر dart-define.
  SupabaseNotificationsDataSource? get _supabase {
    if (!SupabaseConfig.isConfigured) {
      return null;
    }
    return _supabaseDataSource ??= SupabaseNotificationsDataSource(
      Supabase.instance.client,
    );
  }

  @override
  Future<ExecuteGuard<List<NotificationEntity>>> getNotifications() async {
    try {
      final supabase = _supabase;
      if (supabase != null) {
        final models = await supabase.getNotifications();
        return .success(data: models.map((model) => model.toEntity()).toList());
      }
      final res = await api.get();
      final result = <NotificationEntity>[];
      for (final item in _asList(res)) {
        final model = NotificationModel.fromJson(item as Map<String, dynamic>);
        result.add(model.toEntity());
      }
      return .success(data: result);
    } catch (error) {
      return .failure(errorInfo: ErrorInfo(message: error.toString()));
    }
  }

  List<dynamic> _asList(dynamic res) {
    if (res is List) {
      return res;
    }
    if (res is Map && res['data'] is List) {
      return (res['data'] as List);
    }
    throw FormatException('صيغة إشعارات غير متوقعة: ${res.runtimeType}');
  }

  @override
  Stream<List<NotificationEntity>> watchNotifications() {
    final supabase = _supabase;
    if (supabase == null) {
      return const Stream.empty();
    }
    return supabase.watchNotifications().map(
      (models) => models.map((model) => model.toEntity()).toList(),
    );
  }

  @override
  Future<ExecuteGuard<void>> markAllAsRead() async {
    try {
      final supabase = _supabase;
      if (supabase != null) {
        await supabase.markAllAsRead();
      } else {
        await api.markAllAsRead();
      }
      return const ExecuteGuard.success(data: null);
    } catch (error) {
      return .failure(errorInfo: ErrorInfo(message: error.toString()));
    }
  }

  @override
  Future<ExecuteGuard<void>> markAsRead({required String id}) async {
    try {
      final supabase = _supabase;
      if (supabase != null) {
        await supabase.markAsRead(id);
      } else {
        await api.markAsRead(id);
      }
      return const ExecuteGuard.success(data: null);
    } catch (error) {
      return .failure(errorInfo: ErrorInfo(message: error.toString()));
    }
  }
}
