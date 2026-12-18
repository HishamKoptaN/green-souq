class AuctionModel {
  const AuctionModel({
    required this.id,
    required this.ownerId,
    required this.title,
    required this.description,
    required this.startPrice,
    required this.currentPrice,
    required this.status,
    this.endsAt,
    this.createdAt,
  });

  final int id;
  final String ownerId;
  final String title;
  final String description;
  final double startPrice;
  final double currentPrice;
  final String status;
  final DateTime? endsAt;
  final DateTime? createdAt;

  factory AuctionModel.fromJson(Map<String, dynamic> json) {
    double toDouble(dynamic v) => v is num ? v.toDouble() : double.tryParse('$v') ?? 0;
    DateTime? dt(dynamic v) => v == null ? null : DateTime.tryParse(v.toString());
    return AuctionModel(
      id: (json['id'] as num).toInt(),
      ownerId: (json['owner_id'] ?? '').toString(),
      title: (json['title'] ?? '') as String,
      description: (json['description'] ?? '') as String,
      startPrice: toDouble(json['start_price']),
      currentPrice: toDouble(json['current_price'] ?? json['start_price']),
      status: (json['status'] ?? 'open') as String,
      endsAt: dt(json['ends_at']),
      createdAt: dt(json['created_at']),
    );
  }
}
