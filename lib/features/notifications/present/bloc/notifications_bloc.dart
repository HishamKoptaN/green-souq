import 'dart:async';

import 'package:error_handler/error_handler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/notification_entity.dart';
import '../../domain/usecases/notifications_use_cases.dart';

part 'notifications_bloc.freezed.dart';
part 'notifications_event.dart';
part 'notifications_state.dart';

@lazySingleton
class NotificationsBloc extends Bloc<NotificationsEvent, NotificationsState> {
  final NotificationsUseCases useCases;
  StreamSubscription<List<NotificationEntity>>? _realtimeSubscription;
  NotificationsBloc(this.useCases) : super(const .initial()) {
    _realtimeSubscription = useCases.watchNotifications().listen((items) {
      if (items.isNotEmpty) {
        add(const NotificationsEvent.getNotifications());
      }
    });
    on<NotificationsEvent>((event, emit) async {
      await event.when(
        getNotifications: (getMore) async {
          try {
            if (!getMore) emit(const .loading());
            final res = await useCases.getNotifications();
            await res.when(
              success: (data) async {
                emit(.loaded(notifications: data ?? []));
              },
              failure: (errorInfo) async {
                emit(.failure(errorInfo: errorInfo));
              },
            );
          } catch (e) {
            emit(.failure(errorInfo: ErrorInfo(message: e.toString())));
          }
        },
        markAllAsRead: () async {
          final current = state.maybeWhen(
            loaded: (notifications) => notifications,
            orElse: () => null,
          );
          if (current == null) {
            return;
          }
          emit(
            .loaded(
              notifications: current
                  .map((item) => item.copyWith(read: true))
                  .toList(),
            ),
          );
          final res = await useCases.markAllAsRead();
          await res.when(
            success: (_) async {},
            failure: (errorInfo) async {
              emit(.loaded(notifications: current));
            },
          );
        },
        markAsRead: (id) async {
          final current = state.maybeWhen(
            loaded: (notifications) => notifications,
            orElse: () => null,
          );
          if (current == null) {
            return;
          }
          final index = current.indexWhere((item) => item.id == id);
          if (index == -1) {
            return;
          }
          final updated = List<NotificationEntity>.from(current);
          updated[index] = updated[index].copyWith(read: true);
          emit(.loaded(notifications: updated));
          final res = await useCases.markAsRead(id: id);
          await res.when(
            success: (_) async {},
            failure: (errorInfo) async {
              final reverted = List<NotificationEntity>.from(updated);
              reverted[index] = reverted[index].copyWith(read: false);
              emit(.loaded(notifications: reverted));
            },
          );
        },
      );
    });
  }

  @override
  Future<void> close() async {
    await _realtimeSubscription?.cancel();
    return super.close();
  }
}
