import 'package:material_ui/material_ui.dart';
import 'package:green/core/di/dependency_injection.dart';

import '../../../domain/entities/product_entity.dart';
import '../../../present/bloc/products_bloc.dart';

/// طلب شراء/طلبية بعدد فقط، بدون أسعار.
class OrderQuantityDialog extends StatefulWidget {
  const OrderQuantityDialog({super.key, required this.product});

  final ProductEntity product;

  @override
  State<OrderQuantityDialog> createState() => _OrderQuantityDialogState();
}

class _OrderQuantityDialogState extends State<OrderQuantityDialog> {
  final _quantity = TextEditingController(text: '1');

  @override
  void dispose() {
    _quantity.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('طلب عدد: ${widget.product.name}'),
      content: TextField(
        controller: _quantity,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(labelText: 'العدد المطلوب'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
        FilledButton(
          onPressed: () async {
            final quantity = int.tryParse(_quantity.text.trim()) ?? 0;
            if (quantity < 1) return;
            final ordered = await getIt<ProductsBloc>().orderProduct(
              productId: widget.product.id,
              quantity: quantity,
            );
            if (!context.mounted) return;
            Navigator.pop(context, ordered);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(ordered ? 'تم إرسال طلب العدد' : 'تعذر إرسال الطلب'),
              ),
            );
          },
          child: const Text('طلب'),
        ),
      ],
    );
  }
}
