import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:green/features/profile/present/bloc/profile_bloc.dart';
import 'package:green/features/profile/present/views/edited_profile/edit_profile_view.dart';
import 'package:green/features/shops/present/view/details/widgets/shop_details_body.dart';

import '../../../../../core/di/dependency_injection.dart';
import '../../../../../core/widgets/custom_scaffold.dart';
import '../../bloc/shops_bloc.dart';

class ShopDetailsView extends StatefulWidget {
  const ShopDetailsView({super.key, required this.id});

  final int id;
  static const String routeName = 'shop-details';

  @override
  State<ShopDetailsView> createState() => _ShopDetailsViewState();
}

class _ShopDetailsViewState extends State<ShopDetailsView> {
  @override
  void initState() {
    super.initState();
    getIt<ShopsBloc>().add(.show(id: widget.id));
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      scroll: true,
      appBar: AppBar(title: const Text('تفاصيل المحل')),
      body: BlocBuilder<ShopsBloc, ShopsState>(
        bloc: getIt<ShopsBloc>(),
        builder: (context, state) {
          return state.maybeMap(
            loaded: (st) {
              final shop = st.shopsRes.shopDetails;
              final currentUserId = getIt<ProfileBloc>()
                  .state
                  .profile
                  ?.profile
                  .id;
              final isOwner =
                  currentUserId != null &&
                  int.tryParse(shop.id) == currentUserId;
              return Column(
                children: [
                  if (isOwner)
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            context.push('/${EditProfileView.routeName}');
                          },
                          icon: const Icon(Icons.edit),
                          label: const Text('تعديل بيانات المحل'),
                        ),
                      ),
                    ),
                  ShopDetailsBody(shop: shop),
                ],
              );
            },
            orElse: () {
              return const SizedBox();
            },
          );
        },
      ),
    );
  }
}
