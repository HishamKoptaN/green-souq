import 'product_model.dart';

class ProductsResModel {
  const ProductsResModel({this.data = const []});

  final List<ProductModel> data;

  factory ProductsResModel.fromJson(Map<String, dynamic> json) {
    final raw = json['data'] as List<dynamic>? ?? const [];
    return ProductsResModel(
      data: raw
          .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
