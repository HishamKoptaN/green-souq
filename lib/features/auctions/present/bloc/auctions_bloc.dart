import 'package:error_handler/error_handler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/auction_entity.dart';
import '../../domain/usecases/auctions_use_cases.dart';

sealed class AuctionsState {
  const AuctionsState();
}
class AuctionsLoading extends AuctionsState { const AuctionsLoading(); }
class AuctionsLoaded extends AuctionsState {
  const AuctionsLoaded(this.auctions);
  final List<AuctionEntity> auctions;
}
class AuctionsError extends AuctionsState {
  const AuctionsError(this.message);
  final String message;
}

class AuctionsCubit extends Cubit<AuctionsState> {
  AuctionsCubit(this._useCases) : super(const AuctionsLoading());
  final AuctionsUseCases _useCases;

  Future<void> load() async {
    emit(const AuctionsLoading());
    final res = await _useCases.getAuctions();
    res.when(
      success: (data) => emit(AuctionsLoaded(data ?? const [])),
      failure: (e) => emit(AuctionsError(e.message)),
    );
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
}
