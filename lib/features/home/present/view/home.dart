import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/di/dependency_injection.dart';
import '../../../../core/widgets/custom_pagination_widget.dart';
import '../../../posts/posts/present/bloc/posts_bloc.dart';
import '../../../posts/posts/present/view/widgets/create_post_widgets/create_post_trigger_card.dart';
import '../../../posts/posts/present/view/widgets/post/posts_list_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});
  static const String routeName = 'home';

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    getIt<PostsBloc>().add(const .watch(type: null, userId: null));
    super.initState();
  }

  Widget _skeletonBox({required double height}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Container(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaginationWidget(
      bottomReachedCallback: () {
        getIt<PostsBloc>().state.mapOrNull(
          loaded: (st) {
            if (st.postsRes.meta.hasNextPage) {
              getIt<PostsBloc>().add(const .fetchNext());
            }
          },
        );
      },
      slivers: [
        SliverToBoxAdapter(
          child: BlocBuilder<PostsBloc, PostsState>(
            bloc: getIt<PostsBloc>(),
            builder: (context, state) {
              return state.maybeMap(
                loaded: (st) {
                  return Column(
                    spacing: 8.h,
                    children: [CreatePostTriggerCard(), PostsListView()],
                  );
                },
                orElse: () {
                  return Skeletonizer(
                    enabled: true,
                    child: Column(
                      spacing: 8.h,
                      children: [
                        _skeletonBox(height: 72.h),
                        _skeletonBox(height: 220.h),
                        _skeletonBox(height: 220.h),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
