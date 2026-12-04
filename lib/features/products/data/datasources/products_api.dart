import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

import '../models/product_orders_res_model.dart';
import '../models/products_res_model.dart';

part 'products_api.g.dart';

@RestApi()
@singleton
abstract class ProductsApi {
  @factoryMethod
  factory ProductsApi(Dio dio) = _ProductsApi;

  @GET('products')
  Future<ProductsResModel> getProducts(@Query('user_id') int userId);

  @POST('products')
  Future<void> addProduct(@Body() Map<String, dynamic> body);

  @GET('product-orders')
  Future<ProductOrdersResModel> getOrders(@Query('product_id') int productId);

  @POST('product-orders/{id}/status')
  Future<void> updateOrderStatus(@Path('id') int id, @Body() Map<String, String?> body);

  @POST('products/{id}/orders')
  Future<void> orderProduct(@Path('id') int id, @Body() Map<String, int> body);
}
