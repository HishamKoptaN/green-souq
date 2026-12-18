import 'package:error_handler/error_handler.dart';
import '../../domain/entities/auction_entity.dart';

abstract class AuctionsRepo {
  Future<ExecuteGuard<List<AuctionEntity>>> getAuctions();
  Future<ExecuteGuard<void>> createAuction({
    required String title,
    required String description,
    required double startPrice,
    DateTime? endsAt,
  });
  Future<ExecuteGuard<void>> placeBid({required int auctionId, required double amount});
  Future<ExecuteGuard<void>> closeAuction(int auctionId);
}

