import 'package:error_handler/error_handler.dart';
import '../entities/auction_entity.dart';
import '../repo/auctions_repo.dart';

class AuctionsUseCases {
  const AuctionsUseCases(this.repo);
  final AuctionsRepo repo;

  Future<ExecuteGuard<List<AuctionEntity>>> getAuctions() => repo.getAuctions();
  Future<ExecuteGuard<void>> createAuction({
    required String title,
    required String description,
    required double startPrice,
    DateTime? endsAt,
  }) => repo.createAuction(title: title, description: description, startPrice: startPrice, endsAt: endsAt);
  Future<ExecuteGuard<void>> placeBid({required int auctionId, required double amount}) =>
      repo.placeBid(auctionId: auctionId, amount: amount);
  Future<ExecuteGuard<void>> closeAuction(int auctionId) => repo.closeAuction(auctionId);
}

