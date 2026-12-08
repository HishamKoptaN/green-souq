class ProductModel {
  const ProductModel({
    required this.id,
    required this.sellerId,
    required this.name,
    this.description,
  });

  final int id;
  final int sellerId;
  final String name;
  final String? description;

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: (json['id'] as num).toInt(),
      sellerId: (json['seller_id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      description: json['description'] as String?,
    );
  }
}
