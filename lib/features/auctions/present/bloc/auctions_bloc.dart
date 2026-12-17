import 'package:error_handler/error_handler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/auction_entity.dart';
import '../../domain/usecases/auctions_use_cases.dart';

sealed class AuctionsState {
  const AuctionsState();
}
class AuctionsLoading extends AuctionsState { const AuctionsLoading(); }
class AuctionsLoaded extends AuctionsState {
  const AuctionsLoaded(this.auctions, {this.showOpenOnly = false});
  final List<AuctionEntity> auctions;
  final bool showOpenOnly;
  List<AuctionEntity> get visible =>
      showOpenOnly ? auctions.where((a) => a.isOpen).toList() : auctions;
}
class AuctionsError extends AuctionsState {
  const AuctionsError(this.message);
  final String message;
}

class AuctionsCubit extends Cubit<AuctionsState> {
  AuctionsCubit(this._useCases) : super(const AuctionsLoading());
  final AuctionsUseCases _useCases;

  Future<void> load() async {
    final showOpenOnly = state is AuctionsLoaded ? (state as AuctionsLoaded).showOpenOnly : false;
    emit(const AuctionsLoading());
    final res = await _useCases.getAuctions();
    res.when(
      success: (data) => emit(AuctionsLoaded(data ?? const [], showOpenOnly: showOpenOnly)),
      failure: (e) => emit(AuctionsError(e.message)),
    );
  }

  void toggleFilter() {
    final s = state;
    if (s is! AuctionsLoaded) return;
    emit(AuctionsLoaded(s.auctions, showOpenOnly: !s.showOpenOnly));
  }

  Future<bool> createAuction({
    required String title,
    required String description,
    required double startPrice,
    DateTime? endsAt,
  }) async {
    final res = await _useCases.createAuction(
      title: title, description: description, startPrice: startPrice, endsAt: endsAt);
    return res.when(success: (_) { load(); return true; }, failure: (_) => false);
  }

  Future<bool> placeBid({required int auctionId, required double amount}) async {
    final res = await _useCases.placeBid(auctionId: auctionId, amount: amount);
    return res.when(success: (_) { load(); return true; }, failure: (_) => false);
  }

  Future<bool> closeAuction(int auctionId) async {
    final res = await _useCases.closeAuction(auctionId);
    return res.when(success: (_) { load(); return true; }, failure: (_) => false);
  }
}
