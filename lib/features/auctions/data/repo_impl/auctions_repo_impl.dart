import 'package:error_handler/error_handler.dart';
import 'package:green/core/config/supabase_config.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/auction_entity.dart';
import '../../domain/repo/auctions_repo.dart';
import '../datasources/supabase_auctions_data_source.dart';
import '../models/auction_model.dart';

class AuctionsRepoImpl implements AuctionsRepo {
  AuctionsRepoImpl();
  SupabaseAuctionsDataSource get _ds {
    if (!SupabaseConfig.isConfigured) {
      throw StateError('Supabase is not configured');
    }
    return SupabaseAuctionsDataSource(Supabase.instance.client);
  }

  @override
  Future<ExecuteGuard<List<AuctionEntity>>> getAuctions() async {
    return customExecuteApiCall(() async {
      final list = await _ds.getAuctions();
      return list.map(_toEntity).toList();
    });
  }

  @override
  Future<ExecuteGuard<void>> createAuction({
    required String title,
    required String description,
    required double startPrice,
    DateTime? endsAt,
  }) {
    return customExecuteApiCall(() => _ds.createAuction(
          title: title,
          description: description,
          startPrice: startPrice,
          endsAt: endsAt,
        ));
  }

  @override
  Future<ExecuteGuard<void>> placeBid({required int auctionId, required double amount}) {
    return customExecuteApiCall(() => _ds.placeBid(auctionId: auctionId, amount: amount));
  }

  @override
  Future<ExecuteGuard<void>> closeAuction(int auctionId) {
    return customExecuteApiCall(() => _ds.closeAuction(auctionId));
  }

  AuctionEntity _toEntity(AuctionModel m) => AuctionEntity(
        id: m.id,
        ownerId: m.ownerId,
        title: m.title,
        description: m.description,
        startPrice: m.startPrice,
        currentPrice: m.currentPrice,
        status: m.status,
        endsAt: m.endsAt,
        createdAt: m.createdAt,
      );
}

