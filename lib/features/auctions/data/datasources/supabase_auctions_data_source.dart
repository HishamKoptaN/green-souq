import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/config/supabase_config.dart';
import '../models/auction_model.dart';

class SupabaseAuctionsDataSource {
  SupabaseAuctionsDataSource(this._client);
  final SupabaseClient _client;
  static const _cols = 'id,owner_id,title,description,start_price,current_price,status,ends_at,created_at';

  Future<List<AuctionModel>> getAuctions() async {
    final rows = await _client.from('auctions').select(_cols).order('created_at', ascending: false);
    return rows.map((r) => AuctionModel.fromJson(Map<String, dynamic>.from(r))).toList();
  }

  Future<void> createAuction({
    required String title,
    required String description,
    required double startPrice,
    DateTime? endsAt,
  }) async {
    await _client.from('auctions').insert({
      'owner_id': SupabaseConfig.currentUserId ?? 'anonymous',
      'title': title,
      'description': description,
      'start_price': startPrice,
      'current_price': startPrice,
      'status': 'open',
      'ends_at': endsAt?.toIso8601String(),
    });
  }

  Future<void> placeBid({required int auctionId, required double amount}) async {
    final uid = SupabaseConfig.currentUserId ?? 'anonymous';
    await _client.from('auction_bids').insert({
      'auction_id': auctionId,
      'bidder_id': uid,
      'amount': amount,
    });
    await _client.from('auctions').update({'current_price': amount}).eq('id', auctionId);
  }

  Future<void> closeAuction(int auctionId) async {
    final uid = SupabaseConfig.currentUserId;
    var q = _client.from('auctions').update({'status': 'closed'}).eq('id', auctionId);
    if (uid != null) q = q.eq('owner_id', uid);
    await q;
  }
}

