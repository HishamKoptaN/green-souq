import 'package:flutter/material.dart';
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
          onPressed: () {
            final quantity = int.tryParse(_quantity.text.trim()) ?? 0;
            if (quantity < 1) return;
            getIt<ProductsBloc>().add(
              ProductsEvent.orderProduct(productId: widget.product.id, quantity: quantity),
            );
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('تم إرسال طلب العدد')),
            );
          },
          child: const Text('طلب'),
        ),
      ],
    );
  }
}
