import 'package:error_handler/error_handler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/product_entity.dart';
import '../../domain/usecases/products_use_cases.dart';

part 'products_bloc.freezed.dart';
part 'products_event.dart';
part 'products_state.dart';

@lazySingleton
class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  ProductsBloc(this.useCases) : super(const ProductsState.loading()) {
    on<ProductsEvent>((event, emit) async {
      await event.when(
        load: (userId) async {
          emit(const ProductsState.loading());
          final result = await useCases.getProducts(userId);
          await result.when(
            success: (products) async {
              emit(ProductsState.loaded(products: products ?? const [], userId: userId));
            },
            failure: (error) async {
              emit(ProductsState.failure(message: error.message));
            },
          );
        },
        addProduct: (name, description) async {
          final current = state;
          final result = await useCases.addProduct(name: name, description: description);
          await result.when(
            success: (_) async {
              final userId = current.maybeMap(loaded: (s) => s.userId, orElse: () => null);
              if (userId != null) {
                add(ProductsEvent.load(userId: userId));
              }
            },
            failure: (error) async {
              emit(ProductsState.failure(message: error.message));
            },
          );
        },
        orderProduct: (productId, quantity) async {
          final result = await useCases.orderProduct(productId: productId, quantity: quantity);
          await result.when(
            success: (_) async {
              final current = state;
              current.maybeWhen(
                loaded: (products, userId) {
                  emit(ProductsState.loaded(products: products, userId: userId));
                },
                orElse: () {},
              );
            },
            failure: (error) async {
              emit(ProductsState.failure(message: error.message));
            },
          );
        },
      );
    });
  }


  /// إضافة منتج وإعادة تحميل قائمة البائع عند النجاح.
  Future<bool> addProduct({required String name, String? description}) async {
    final current = state;
    final result = await useCases.addProduct(name: name, description: description);
    return result.when(
      success: (_) {
        final userId = current.maybeWhen(loaded: (_, userId) => userId, orElse: () => null);
        if (userId != null) {
          add(ProductsEvent.load(userId: userId));
        }
        return true;
      },
      failure: (_) => false,
    );
  }

  /// إرسال طلب عدد ثم إرجاع نجاح الحفظ في API.
  Future<bool> orderProduct({required int productId, required int quantity}) async {
    final result = await useCases.orderProduct(productId: productId, quantity: quantity);
    return result.when(
      success: (_) => true,
      failure: (_) => false,
    );
  }

  final ProductsUseCases useCases;
}
