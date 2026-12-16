import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/di/dependency_injection.dart';
import '../../../../core/widgets/forms/translated_text.dart';
import '../../../auth/sign_up/domain/entities/sign_up_req_entity.dart';
import '../../../profile/present/bloc/profile_bloc.dart';
import '../bloc/products_bloc.dart';
import 'widgets/add_product_dialog.dart';

/// منتجات مهندس المبيعات التي يوزعها، بدون عرض أسعار.
class ProductsView extends StatefulWidget {
  const ProductsView({super.key});
  static const String routeName = 'products';
  static const String legacyRouteName = 'products-coming-soon';

  @override
  State<ProductsView> createState() => _ProductsViewState();
}

@Deprecated('Use ProductsView')
typedef ProductsComingSoonView = ProductsView;

class _ProductsViewState extends State<ProductsView> {
  int? _userId;

  @override
  void initState() {
    super.initState();
    _userId = getIt<ProfileBloc>().state.profile?.profile.id;
    final isSalesEngineer =
        getIt<ProfileBloc>().state.profile?.profile.userType == UserType.salesEngineer;
    if (isSalesEngineer && _userId != null) {
      getIt<ProductsBloc>().add(ProductsEvent.load(userId: _userId!));
    }
  }

  bool get _isSalesEngineer {
    return getIt<ProfileBloc>().state.profile?.profile.userType == UserType.salesEngineer;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const TrText('المنتجات')),
      floatingActionButton: _isSalesEngineer
          ? FloatingActionButton.extended(
              onPressed: () {
                showDialog<void>(
                  context: context,
                  builder: (context) => const AddProductDialog(),
                );
              },
              icon: const Icon(LucideIcons.plus),
              label: const TrText('إضافة منتج'),
            )
          : null,
      body: _isSalesEngineer
          ? BlocBuilder<ProductsBloc, ProductsState>(
              bloc: getIt<ProductsBloc>(),
              builder: (context, state) {
                return state.maybeMap(
                  loaded: (st) {
                    if (st.products.isEmpty) {
                      return _empty(context);
                    }
                    return ListView(
                      children: [
                        for (final product in st.products)
                          ListTile(
                            title: TrText(product.name),
                            subtitle: product.description?.isEmpty ?? true
                                ? null
                                : TrText(product.description!),
                          ),
                      ],
                    );
                  },
                  failure: (st) => Center(child: TrText(st.message)),
                  orElse: () => const Center(child: CircularProgressIndicator()),
                );
              },
            )
          : _empty(context),
    );
  }

  Widget _empty(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: .center,
        children: [
          Icon(LucideIcons.leaf, size: 56.r),
          SizedBox(height: 16.h),
          const TrText('لا توجد منتجات'),
          SizedBox(height: 8.h),
          const TrText('مهندس المبيعات يضيف المنتجات التي يوزعها ليعرف المحلات'),
        ],
      ),
    );
  }
}
