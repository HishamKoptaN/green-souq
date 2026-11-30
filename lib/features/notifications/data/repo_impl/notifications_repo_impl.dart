import 'package:injectable/injectable.dart';

import 'package:error_handler/error_handler.dart';

import '../../domain/entities/notification_entity.dart';
import '../../domain/repo/notifications_repo.dart';
import '../datasources/notifications_api.dart';
import '../mappers/notification_mapper.dart';
import '../models/notification_model.dart';

@LazySingleton(as: NotificationsRepo)
class NotificationsRepoImpl implements NotificationsRepo {
  final NotificationsApi api;
  NotificationsRepoImpl(this.api);

  @override
  Future<ExecuteGuard<List<NotificationEntity>>> getNotifications() async {
    try {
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
  Future<ExecuteGuard<void>> markAllAsRead() async {
    try {
      await api.markAllAsRead();
      return const ExecuteGuard.success(data: null);
    } catch (error) {
      return .failure(errorInfo: ErrorInfo(message: error.toString()));
    }
  }

  @override
  Future<ExecuteGuard<void>> markAsRead({required String id}) async {
    try {
      await api.markAsRead(id);
      return const ExecuteGuard.success(data: null);
    } catch (error) {
      return .failure(errorInfo: ErrorInfo(message: error.toString()));
    }
  }
}
