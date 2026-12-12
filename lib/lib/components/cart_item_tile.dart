import 'package:flutter/material.dart';

import '../models/cart_model.dart';
import '../models/product_extensions.dart';
import 'app_network_image.dart';

class CartItemTile extends StatelessWidget {
  final CartItem item;
  const CartItemTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final p = item.product;
    return Card(
      child: ListTile(
        leading: SizedBox(
          width: 56,
          height: 56,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: AppNetworkImage(url: p.imageUrl),
          ),
        ),
        title: Text(p.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(formatMoney(p.priceValue * item.quantity, p.currency)),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: () => cart.decrease(p),
              icon: const Icon(Icons.remove_circle_outline),
            ),
            Text('${item.quantity}'),
            IconButton(
              onPressed: () => cart.add(p),
              icon: const Icon(Icons.add_circle_outline),
            ),
          ],
        ),
      ),
    );
  }
}
