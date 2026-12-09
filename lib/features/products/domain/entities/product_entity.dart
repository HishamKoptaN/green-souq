class ProductEntity {
  const ProductEntity({
    required this.id,
    required this.sellerId,
    required this.name,
    this.description,
  });

  final int id;
  final int sellerId;
  final String name;
  final String? description;
}
