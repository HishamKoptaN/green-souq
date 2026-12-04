class ProductOrderEntity {
  const ProductOrderEntity({required this.id, required this.productId, required this.userId, required this.quantity, required this.status});
  final int id;
  final int productId;
  final int userId;
  final int quantity;
  final String status;
}
