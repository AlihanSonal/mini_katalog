import 'package:flutter/material.dart';

import '../components/cart_item_tile.dart';
import '../components/state_message.dart';
import '../models/cart_model.dart';
import '../models/product_extensions.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sepetim'),
        actions: [
          IconButton(
            tooltip: 'Sepeti temizle',
            onPressed: cart.clear,
            icon: const Icon(Icons.delete_sweep_outlined),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: cart,
        builder: (context, _) {
          if (cart.isEmpty) {
            return const StateMessage(
              icon: Icons.shopping_cart_outlined,
              message: 'Sepetiniz boş',
            );
          }
          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(12),
                  itemCount: cart.items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, i) =>
                      CartItemTile(item: cart.items[i]),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                child: SafeArea(
                  top: false,
                  child: Row(
                    children: [
                      Text(
                        'Toplam: ${formatMoney(cart.totalPrice, cart.currency)}',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const Spacer(),
                      FilledButton(
                        onPressed: () {
                          cart.clear();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Sipariş verildi (simülasyon)'),
                            ),
                          );
                        },
                        child: const Text('Siparişi Tamamla'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
