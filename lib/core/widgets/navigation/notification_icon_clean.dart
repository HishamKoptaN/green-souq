import 'package:badges/badges.dart' as badges;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../features/notifications/present/view/notifications_view.dart';
import '../../theme/extensions/theme_ext.dart';
import '../forms/translated_text.dart';

class NotificationIcon extends StatefulWidget {
  const NotificationIcon({super.key});

  @override
  State<NotificationIcon> createState() => _NotificationIconState();
}

class _NotificationIconState extends State<NotificationIcon> {
  late final Stream<int> _notificationCountStream;

  @override
  void initState() {
    super.initState();
    // _notificationCountStream = _db.watchUploadingDocsCount();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<int>(
      stream: _notificationCountStream,
      builder: (context, snapshot) {
        final count = snapshot.data ?? 0;

        return IconButton(
          icon: badges.Badge(
            badgeContent: TrText(
              count.toString(),
              style: context.textTheme.labelSmall?.copyWith(
                color: context.colorScheme.onError,
              ),
            ),
            showBadge: count > 0,
            badgeStyle: badges.BadgeStyle(
              badgeColor: context.colorScheme.error,
              padding: EdgeInsets.all(4.w),
            ),
            child: Icon(
              Icons.notifications,
              color: context.colorScheme.onPrimary,
              size: 24.w,
            ),
          ),
          onPressed: () {
            Navigator.of(context).pushNamed(NotificationsView.routeName);
          },
        );
      },
    );
  }
}
