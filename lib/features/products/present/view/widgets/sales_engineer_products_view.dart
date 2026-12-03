import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:green/core/di/dependency_injection.dart';

import '../../../../auth/sign_up/domain/entities/sign_up_req_entity.dart';
import '../../../present/bloc/products_bloc.dart';
import '../../../../profile/present/bloc/profile_bloc.dart';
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
                    subtitle: product.description?.isEmpty ?? true ? null : Text(product.description!),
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
