import 'product_order_model.dart';

class ProductOrdersResModel {
  const ProductOrdersResModel({this.data = const []});
  final List<ProductOrderModel> data;
  factory ProductOrdersResModel.fromJson(Map<String, dynamic> json) {
    final raw = json['data'] as List<dynamic>? ?? const [];
    return ProductOrdersResModel(data: raw.map((e) => ProductOrderModel.fromJson(e as Map<String, dynamic>)).toList());
  }
}
