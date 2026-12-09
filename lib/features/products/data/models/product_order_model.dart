class ProductOrderModel {
  const ProductOrderModel({required this.id, required this.productId, required this.userId, required this.quantity, required this.status});
  final int id;
  final int productId;
  final int userId;
  final int quantity;
  final String status;
  factory ProductOrderModel.fromJson(Map<String, dynamic> json) {
    return ProductOrderModel(
      id: (json['id'] as num).toInt(),
      productId: (json['product_id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
      quantity: (json['quantity'] as num).toInt(),
      status: json['status'] as String? ?? 'requested',
    );
  }
}
