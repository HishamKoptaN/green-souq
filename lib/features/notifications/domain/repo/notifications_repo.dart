import 'package:error_handler/error_handler.dart';
import '../entities/notification_entity.dart';

abstract class NotificationsRepo {
  Future<ExecuteGuard<List<NotificationEntity>>> getNotifications();
  Stream<List<NotificationEntity>> watchNotifications();
  Future<ExecuteGuard<void>> markAsRead({required String id});
  Future<ExecuteGuard<void>> markAllAsRead();
}
