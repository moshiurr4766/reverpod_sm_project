import 'package:flutter/material.dart';
import 'package:riverpod_sm_project/features/cart/models/cart_item_model.dart';

class CartItemTile extends StatelessWidget {
  final CartItemModel item;
  final VoidCallback onRemove;

  const CartItemTile({super.key, required this.item, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: SizedBox(
          width: 56,
          child: Image.network(item.product.imageUrl, fit: BoxFit.cover),
        ),
        title: Text(item.product.title),
        subtitle: Text(
          'Qty: ${item.quantity} • \$${(item.product.price * item.quantity).toStringAsFixed(2)}',
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete),
          onPressed: onRemove,
        ),
      ),
    );
  }
}
