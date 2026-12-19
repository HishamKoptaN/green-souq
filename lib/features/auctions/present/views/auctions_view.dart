import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../../core/di/dependency_injection.dart';
import '../../../../core/widgets/feedback/custom_empty_widget.dart';
import '../../../../core/widgets/feedback/custom_error_widg.dart';
import '../../../../core/widgets/forms/translated_text.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../bloc/auctions_bloc.dart';
import 'widgets/add_auction_dialog.dart';
import 'widgets/auction_tile.dart';

class AuctionsView extends StatefulWidget {
  const AuctionsView({super.key});
  static const String routeName = 'auctions';

  @override
  State<AuctionsView> createState() => _AuctionsViewState();
}

class _AuctionsViewState extends State<AuctionsView> {
  Widget _skeletonBox({required double height}) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12.r),
      ),
    );
  }

  Widget _skeletonList() {
    return Skeletonizer(
      enabled: true,
      child: ListView.separated(
        padding: EdgeInsets.all(12.r),
        itemCount: 4,
        separatorBuilder: (_, __) => SizedBox(height: 8.h),
        itemBuilder: (_, __) => _skeletonBox(height: 160.h),
      ),
    );
  }

  late final AuctionsCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = getIt<AuctionsCubit>()..load();
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const TrText('المزادات')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showDialog<void>(
          context: context, builder: (_) => AddAuctionDialog(cubit: _cubit)),
        icon: const Icon(LucideIcons.plus),
        label: const TrText('فتح مزاد'),
      ),
      body: BlocBuilder<AuctionsCubit, AuctionsState>(
        bloc: _cubit,
        builder: (context, state) {
          return switch (state) {
            AuctionsLoading() => _skeletonList(),
            AuctionsError(:final message) => CustomErrorWidget(message: message, onRetry: _cubit.load),
            AuctionsLoaded() => Column(
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(12.w, 8.h, 12.w, 0),
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: FilterChip(
                        label: const TrText('المفتوحة فقط'),
                        selected: state.showOpenOnly,
                        onSelected: (_) => _cubit.toggleFilter(),
                      ),
                    ),
                  ),
                  Expanded(
                    child: state.visible.isEmpty
                        ? const CustomEmptyWidget(icon: Icon(Icons.gavel_outlined), title: 'لا توجد مزادات', subtitle: 'كن أول من يعرض منتجاً ويفتح مزاداً')
                        : RefreshIndicator(
                            onRefresh: _cubit.load,
                            child: ListView.separated(
                              padding: EdgeInsets.all(12.r),
                              itemCount: state.visible.length,
                              separatorBuilder: (_, __) => SizedBox(height: 8.h),
                              itemBuilder: (_, i) {
                                final a = state.visible[i];
                                return AuctionTile(
                                  auction: a,
                                  onBid: (amount) => _cubit.placeBid(auctionId: a.id, amount: amount),
                                  onClose: () => _cubit.closeAuction(a.id),
                                );
                              },
                            ),
                          ),
                  ),
                ],
              ),
          };
        },
      ),
    );
  }
}
