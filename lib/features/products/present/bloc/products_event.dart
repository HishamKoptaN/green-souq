part of 'products_bloc.dart';

@freezed
abstract class ProductsEvent with _$ProductsEvent {
  const factory ProductsEvent.load({required int userId}) = _Load;
  const factory ProductsEvent.addProduct({required String name, String? description}) = _AddProduct;
  const factory ProductsEvent.orderProduct({required int productId, required int quantity}) = _OrderProduct;
}
