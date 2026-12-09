part of 'products_bloc.dart';

@freezed
abstract class ProductsState with _$ProductsState {
  const factory ProductsState.loading() = _Loading;
  const factory ProductsState.loaded({required List<ProductEntity> products, int? userId}) = _Loaded;
  const factory ProductsState.failure({required String message}) = _Failure;
}
