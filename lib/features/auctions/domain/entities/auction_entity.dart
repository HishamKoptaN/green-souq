class AuctionEntity {
  const AuctionEntity({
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

  bool get isOpen => status == 'open';
}
