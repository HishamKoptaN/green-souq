import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:green/core/di/dependency_injection.dart';
import 'package:green/features/posts/posts/present/bloc/posts_bloc.dart';
import 'package:green/features/profile/present/bloc/profile_bloc.dart';
import 'package:green/features/posts/hide/domain/entities/hide_req.dart';
import 'package:green/features/posts/posts/present/view/widgets/post/custom_header_post.dart';
import 'package:green/features/posts/posts/present/view/widgets/post/show_post_report_dialog.dart';

class CustomMoreHorizPopup extends StatelessWidget {
  const CustomMoreHorizPopup({super.key, required this.widget});

  final CustomPostHeader widget;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      onSelected: (value) {
        if (value == 'edit') {
        } else if (value == 'delete') {
          showDialog<bool>(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: const Text('حذف المنشور'),
                content: const Text('هل تريد حذف هذا المنشور؟'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: const Text('إلغاء'),
                  ),
                  FilledButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: const Text('حذف'),
                  ),
                ],
              );
            },
          ).then((confirmed) {
            if (confirmed ?? false) {
              getIt<PostsBloc>().add(PostsEvent.deletePost(id: widget.post.id));
            }
          });
        } else if (value == 'report') {
          showPostReportDialog(
            context: context,
            id: widget.post.id,
            type: widget.post.type ?? 'social',
          );
        } else if (value == 'hide') {
          getIt<PostsBloc>().add(
            PostsEvent.hide(
              hideReq: HideReq(
                id: widget.post.id,
                type: widget.post.type ?? 'social',
              ),
            ),
          );
        }
      },
      itemBuilder: (BuildContext context) {
        final currentUserId = getIt<ProfileBloc>().state.profile?.profile.id;
        final isMyPost =
            widget.post.author == null ||
            widget.post.author?.id == currentUserId;
        if (isMyPost) {
          return [
            const PopupMenuItem<String>(
              value: 'delete',
              child: MoreHorizPopupPostItem(
                iconPath: "assets/images/delete_icon.svg",
                title: "حذف",
              ),
            ),
          ];
        } else {
          return [
            const PopupMenuItem<String>(
              value: 'report',
              child: MoreHorizPopupPostItem(
                iconPath: "assets/images/report-icon.svg",
                title: "إبلاغ",
              ),
            ),
            const PopupMenuItem<String>(
              value: 'hide',
              child: MoreHorizPopupPostItem(
                iconPath: "assets/images/hide_icon.svg",
                title: "إخفاء",
              ),
            ),
          ];
        }
      },
      icon: Icon(Icons.more_horiz, size: 20.r),
    );
  }
}

class MoreHorizPopupPostItem extends StatelessWidget {
  const MoreHorizPopupPostItem({
    super.key,
    required this.iconPath,
    required this.title,
  });

  final String iconPath, title;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return SizedBox(
      width: .infinity,
      child: Row(
        children: [
          SvgPicture.asset(iconPath, width: 24.r, height: 24.r),
          SizedBox(width: 12.w),
          Text(title, style: tt.bodyMedium?.copyWith(color: cs.onSurface)),
        ],
      ),
    );
  }
}
