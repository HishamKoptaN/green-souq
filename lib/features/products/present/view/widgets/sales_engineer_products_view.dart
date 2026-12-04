import 'package:error_handler/error_handler.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:green/core/di/dependency_injection.dart';

import '../../../../auth/sign_up/domain/entities/sign_up_req_entity.dart';
import '../../../present/bloc/products_bloc.dart';
import '../../../../profile/present/bloc/profile_bloc.dart';
import 'package:green/features/products/domain/entities/product_order_entity.dart';
import 'package:green/features/products/domain/usecases/products_use_cases.dart';
import 'order_quantity_dialog.dart';

/// منتجات مهندس المبيعات داخل البروفايل لأصحاب المحلات.
class SalesEngineerProductsView extends StatefulWidget {
  const SalesEngineerProductsView({super.key, required this.engineerId});

  final int engineerId;

  @override
  State<SalesEngineerProductsView> createState() => _SalesEngineerProductsViewState();
}

class _SalesEngineerProductsViewState extends State<SalesEngineerProductsView> {
  @override
  void initState() {
    super.initState();
    getIt<ProductsBloc>().add(ProductsEvent.load(userId: widget.engineerId));
  }

  bool get _isShopOwner {
    return getIt<ProfileBloc>().state.profile?.profile.userType == UserType.shop;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsBloc, ProductsState>(
      bloc: getIt<ProductsBloc>(),
      builder: (context, state) {
        return state.maybeMap(
          loaded: (st) {
            if (st.products.isEmpty) {
              return Padding(
                padding: .all(16.r),
                child: const Text('لا توجد منتجات مضافة'),
              );
            }
            return Column(
              crossAxisAlignment: .start,
              children: [
                Padding(
                  padding: .all(16.r),
                  child: Text('المنتجات الموزعة', style: Theme.of(context).textTheme.titleMedium),
                ),
                for (final product in st.products)
                  ListTile(
                    title: Text(product.name),
                    subtitle: Column(
                      crossAxisAlignment: .start,
                      children: [
                        if (product.description?.isNotEmpty ?? false) Text(product.description!),
                        _OrderHistory(productId: product.id),
                      ],
                    ),
                    trailing: _isShopOwner
                        ? FilledButton(
                            onPressed: () {
                              showDialog<void>(
                                context: context,
                                builder: (context) => OrderQuantityDialog(product: product),
                              );
                            },
                            child: const Text('طلب عدد'),
                          )
                        : null,
                  ),
              ],
            );
          },
          failure: (st) => Padding(padding: .all(16.r), child: Text(st.message)),
          orElse: () => const Padding(padding: EdgeInsets.all(16), child: Center(child: CircularProgressIndicator())),
        );
      },
    );
  }
}

class _OrderHistory extends StatelessWidget {
  const _OrderHistory({required this.productId});

  final int productId;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ExecuteGuard<List<ProductOrderEntity>>>(
      future: getIt<ProductsUseCases>().getOrders(productId),
      builder: (context, snapshot) {
        final orders = snapshot.data?.when(
              success: (orders) => orders ?? const [],
              failure: (_) => const [],
            ) ??
            const [];
        if (orders.isEmpty) return const SizedBox.shrink();
        return Padding(
          padding: .only(top: 4),
          child: Text('طلبات العدد: ${orders.map((o) => '${o.quantity} (${o.status})').join(', ')}'),
        );
      },
    );
  }
}
