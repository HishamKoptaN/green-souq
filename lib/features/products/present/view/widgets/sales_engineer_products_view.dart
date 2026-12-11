import 'package:error_handler/error_handler.dart';
import 'package:material_ui/material_ui.dart';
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
  final _ordersRevision = ValueNotifier<int>(0);

  @override
  void initState() {
    super.initState();
    getIt<ProductsBloc>().add(ProductsEvent.load(userId: widget.engineerId));
  }

  bool get _isShopOwner {
    return getIt<ProfileBloc>().state.profile?.profile.userType == UserType.shop;
  }

  @override
  void dispose() {
    _ordersRevision.dispose();
    super.dispose();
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
                        _OrderHistory(productId: product.id, revision: _ordersRevision),
                      ],
                    ),
                    trailing: _isShopOwner
                        ? FilledButton(
                            onPressed: () async {
                              final ordered = await showDialog<bool>(
                                context: context,
                                builder: (context) => OrderQuantityDialog(product: product),
                              );
                              if (ordered == true) _ordersRevision.value++;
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

class _OrderHistory extends StatefulWidget {
  const _OrderHistory({required this.productId, required this.revision});

  final int productId;
  final ValueNotifier<int> revision;

  @override
  State<_OrderHistory> createState() => _OrderHistoryState();
}

class _OrderHistoryState extends State<_OrderHistory> {
  late Future<ExecuteGuard<List<ProductOrderEntity>>> _ordersFuture;

  @override
  void initState() {
    super.initState();
    _ordersFuture = _fetch();
    widget.revision.addListener(_onRevision);
  }

  @override
  void dispose() {
    widget.revision.removeListener(_onRevision);
    super.dispose();
  }

  Future<ExecuteGuard<List<ProductOrderEntity>>> _fetch() =>
      getIt<ProductsUseCases>().getOrders(widget.productId);

  void _onRevision() {
    if (!mounted) return;
    setState(() => _ordersFuture = _fetch());
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ExecuteGuard<List<ProductOrderEntity>>>(
      future: _ordersFuture,
      builder: (context, snapshot) {
        final orders = snapshot.data?.when(
              success: (orders) => orders ?? const [],
              failure: (_) => const [],
            ) ??
            const [];
        if (orders.isEmpty) return const SizedBox.shrink();
        return Column(
          crossAxisAlignment: .start,
          children: [
            Padding(
              padding: .only(top: 4),
              child: Text('طلبات العدد', style: Theme.of(context).textTheme.labelMedium),
            ),
            for (final order in orders)
              _OrderRow(
                order: order,
                onChanged: _onRevision,
              ),
          ],
        );
      },
    );
  }
}

class _OrderRow extends StatelessWidget {
  const _OrderRow({required this.order, required this.onChanged});

  final ProductOrderEntity order;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text('${order.quantity} (${order.status})')),
        PopupMenuButton<String>(
          onSelected: (status) async {
            String? reason;
            if (status == 'rejected') {
              reason = await showDialog<String?>(
                context: context,
                builder: (context) => const OrderRejectReasonDialog(),
              );
              if (reason == null) return;
            }
            if (!context.mounted) return;
            final result = await getIt<ProductsUseCases>().updateOrderStatus(order.id, status, reason: reason);
            if (!context.mounted) return;
            result.when(
              success: (_) {
                onChanged();
              },
              failure: (error) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(error.message)),
                );
              },
            );
          },
          itemBuilder: (context) => const [
            PopupMenuItem(value: 'accepted', child: Text('قبول')),
            PopupMenuItem(value: 'fulfilled', child: Text('تم التنفيذ')),
            PopupMenuItem(value: 'rejected', child: Text('رفض')),
          ],
          child: const Icon(Icons.more_vert),
        ),
      ],
    );
  }
}

class OrderRejectReasonDialog extends StatefulWidget {
  const OrderRejectReasonDialog({super.key});

  @override
  State<OrderRejectReasonDialog> createState() => _OrderRejectReasonDialogState();
}

class _OrderRejectReasonDialogState extends State<OrderRejectReasonDialog> {
  final _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('سبب الرفض'),
      content: TextField(
        controller: _reason,
        maxLines: 3,
        decoration: const InputDecoration(labelText: 'السبب'),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء')),
        FilledButton(
          onPressed: () {
            if (_reason.text.trim().isEmpty) return;
            Navigator.pop(context, _reason.text.trim());
          },
          child: const Text('رفض'),
        ),
      ],
    );
  }
}
