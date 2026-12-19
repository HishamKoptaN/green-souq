import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/di/dependency_injection.dart';
import '../../../../core/theme/extensions/theme_ext.dart';
import '../../../../core/widgets/feedback/custom_empty_widget.dart';
import '../../../../core/widgets/feedback/custom_error_widg.dart';
import '../../../../core/widgets/forms/translated_text.dart';
import '../bloc/notifications_bloc.dart';
import '../../domain/entities/notification_entity.dart';
import 'widgets/widgets.dart';

class NotificationsView extends StatefulWidget {
  const NotificationsView({super.key});

  static const String routeName = 'notifications';

  @override
  State<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView> {
  final NotificationsBloc _bloc = getIt<NotificationsBloc>();

  @override
  void initState() {
    super.initState();
    _bloc.add(const NotificationsEvent.getNotifications());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TrText('الإشعارات'),
        actions: [
          BlocBuilder<NotificationsBloc, NotificationsState>(
            bloc: _bloc,
            builder: (context, state) {
              final hasUnread = state.maybeWhen(
                loaded: (notifications) =>
                    (notifications ?? []).any((item) => !item.read),
                orElse: () => false,
              );
              if (!hasUnread) {
                return const SizedBox.shrink();
              }
              return IconButton(
                onPressed: () {
                  _bloc.add(const NotificationsEvent.markAllAsRead());
                },
                icon: Icon(Icons.done_all, size: 22.r),
                tooltip: 'تحديد الكل كمقروء',
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<NotificationsBloc, NotificationsState>(
        bloc: _bloc,
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Skeletonizer(
              enabled: true,
              child: ListView.separated(
                padding: .all(12.r),
                itemCount: 5,
                itemBuilder: (context, index) {
                  return const NotificationRow(
                    item: NotificationEntity(
                      id: 'skeleton',
                      title: 'تحميل الإشعار',
                      body: 'نص الإشعار',
                      createdAt: 'اليوم',
                    ),
                  );
                },
                separatorBuilder: (context, index) => const Divider(),
              ),
            ),
            loaded: (notifications) {
              if (notifications == null || notifications.isEmpty) {
                return CustomEmptyWidget(
                  icon: Icon(
                    Icons.notifications_none,
                    size: 48.r,
                    color: context.colorScheme.primary,
                  ),
                  title: 'لا توجد إشعارات',
                  subtitle: 'ستظهر الإشعارات هنا عند توفرها',
                );
              }
              return RefreshIndicator(
                onRefresh: () async => _bloc.add(const NotificationsEvent.getNotifications()),
                child: ListView.separated(
                  padding: .all(12.r),
                  itemCount: notifications.length,
                  itemBuilder: (context, index) {
                    return NotificationRow(
                      item: notifications[index],
                      onTap: () {
                        _bloc.add(
                          NotificationsEvent.markAsRead(
                            id: notifications[index].id,
                          ),
                        );
                      },
                    );
                  },
                  separatorBuilder: (context, index) {
                    return Divider(
                      color: context.colorScheme.outlineVariant.withValues(alpha: 0.5),
                    );
                  },
                ),
              );
            },
            failure: (errorInfo) {
              return CustomErrorWidget(
                message: errorInfo.message,
                onRetry: () => _bloc.add(const NotificationsEvent.getNotifications()),
              );
            },
            orElse: () => Skeletonizer(
              enabled: true,
              child: ListView.separated(
                padding: .all(12.r),
                itemCount: 5,
                itemBuilder: (context, index) {
                  return const NotificationRow(
                    item: NotificationEntity(
                      id: 'skeleton',
                      title: 'تحميل الإشعار',
                      body: 'نص الإشعار',
                      createdAt: 'اليوم',
                    ),
                  );
                },
                separatorBuilder: (context, index) => const Divider(),
              ),
            ),
          );
        },
      ),
    );
  }
}
