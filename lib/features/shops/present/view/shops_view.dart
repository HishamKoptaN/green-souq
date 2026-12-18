import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:green/core/di/dependency_injection.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/widgets/custom_pagination_widget.dart';
import '../bloc/shops_bloc.dart';
import 'widgets/modal/suggest_shop_dialog.dart';
import 'widgets/shops_body.dart';

class ShopsView extends StatelessWidget {
  const ShopsView({super.key});
  static const String routeName = 'shops';

  Future<void> _refresh() async {
    final bloc = getIt<ShopsBloc>();
    final refreshed = bloc.stream.firstWhere((state) {
      return state.maybeWhen(
        loaded: (_, _, _, _, _, _) {
          return true;
        },
        orElse: () {
          return false;
        },
      );
    });
    bloc.add(const .refresh());
    await refreshed;
  }

  Widget _skeletonBox(BuildContext context, {required double height}) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12.r),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    {
      return Scaffold(
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            showDialog<void>(
              context: context,
              builder: (context) {
                return const SuggestShopDialog();
              },
            );
          },
          icon: const Icon(Icons.add_location_alt_outlined),
          label: const Text('أضف موقع محل'),
        ),
        body: RefreshIndicator(
        onRefresh: _refresh,
        child: CustomPaginationWidget(
          bottomReachedCallback: () {
            getIt<ShopsBloc>().state.mapOrNull(
              loaded: (st) {
                if (st.shopsRes.meta.hasNextPage) {
                  getIt<ShopsBloc>().add(const .fetchNext());
                }
              },
            );
          },
          slivers: [
            BlocBuilder<ShopsBloc, ShopsState>(
              bloc: getIt<ShopsBloc>(),
              builder: (context, state) {
                return state.maybeMap(
                  loaded: (st) {
                    return SliverToBoxAdapter(
                      child: ShopsBody(shopsRes: st.shopsRes),
                    );
                  },
                  orElse: () {
                    return Skeletonizer(
                      enabled: true,
                      child: SliverList.builder(
                        itemCount: 4,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.fromLTRB(12.w, 12.h, 12.w, 0),
                            child: _skeletonBox(context, height: 120.h),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
      );
    }
  }
}
