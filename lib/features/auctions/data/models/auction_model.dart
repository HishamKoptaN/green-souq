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
  });

  final int id;
  final String ownerId;
  final String title;
  final String description;
  final double startPrice;
  final double currentPrice;
  final String status;
  final DateTime? endsAt;

  factory AuctionModel.fromJson(Map<String, dynamic> json) {
    double toDouble(dynamic v) => v is num ? v.toDouble() : double.tryParse('$v') ?? 0;
    return AuctionModel(
      id: (json['id'] as num).toInt(),
      ownerId: (json['owner_id'] ?? '').toString(),
      title: (json['title'] ?? '') as String,
      description: (json['description'] ?? '') as String,
      startPrice: toDouble(json['start_price']),
      currentPrice: toDouble(json['current_price'] ?? json['start_price']),
      status: (json['status'] ?? 'open') as String,
      endsAt: json['ends_at'] == null ? null : DateTime.tryParse(json['ends_at'].toString()),
    );
  }
}
