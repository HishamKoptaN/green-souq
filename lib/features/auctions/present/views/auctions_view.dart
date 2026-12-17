import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../../core/di/dependency_injection.dart';
import '../../../../core/widgets/feedback/custom_empty_widget.dart';
import '../../../../core/widgets/feedback/custom_error_widg.dart';
import '../../../../core/widgets/forms/translated_text.dart';
import '../../../../core/widgets/loading/custom_circular_progress.dart';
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
          context: context,
          builder: (_) => AddAuctionDialog(cubit: _cubit),
        ),
        icon: const Icon(LucideIcons.plus),
        label: const TrText('فتح مزاد'),
      ),
      body: BlocBuilder<AuctionsCubit, AuctionsState>(
        bloc: _cubit,
        builder: (context, state) {
          return switch (state) {
            AuctionsLoading() => const Center(child: CustomCircularProgress()),
            AuctionsError(:final message) => CustomErrorWidget(
                message: message, onRetry: _cubit.load),
            AuctionsLoaded(:final auctions) => auctions.isEmpty
                ? const CustomEmptyWidget(
                    icon: Icon(Icons.gavel_outlined),
                    title: 'لا توجد مزادات',
                    subtitle: 'كن أول من يعرض منتجاً ويفتح مزاداً')
                : RefreshIndicator(
                    onRefresh: _cubit.load,
                    child: ListView.separated(
                      padding: EdgeInsets.all(12.r),
                      itemCount: auctions.length,
                      separatorBuilder: (_, __) => SizedBox(height: 8.h),
                      itemBuilder: (_, i) => AuctionTile(
                        auction: auctions[i],
                        onBid: (amount) => _cubit.placeBid(
                            auctionId: auctions[i].id, amount: amount),
                      ),
                    ),
                  ),
          };
        },
      ),
    );
  }
}
