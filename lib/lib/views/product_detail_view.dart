import 'package:flutter/material.dart';

import '../components/app_network_image.dart';
import '../components/cart_button.dart';
import '../models/cart_model.dart';
import '../models/product_extensions.dart';
import '../models/product_model.dart';

class ProductDetailView extends StatelessWidget {
  const ProductDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    // Route argument olarak gelen ürün
    final product = ModalRoute.of(context)!.settings.arguments as Data;
    final theme = Theme.of(context);
    final specs = product.specs ?? {};

    return Scaffold(
      appBar: AppBar(
        title: Text(product.title, overflow: TextOverflow.ellipsis),
        actions: const [CartButton()],
      ),
      body: ListView(
        children: [
          Container(
            height: 280,
            color: Colors.black12,
            child: AppNetworkImage(url: product.imageUrl, fit: BoxFit.contain),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.title, style: theme.textTheme.headlineSmall),
                if ((product.tagline ?? '').isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(product.tagline!, style: theme.textTheme.bodyMedium),
                ],
                const SizedBox(height: 12),
                Text(
                  product.priceText,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Text(product.description ?? ''),
                if (specs.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  Text('Özellikler', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Card(
                    child: Column(
                      children: specs.entries
                          .map((e) => ListTile(
                                dense: true,
                                title: Text(_prettify(e.key)),
                                trailing: ConstrainedBox(
                                  constraints:
                                      const BoxConstraints(maxWidth: 180),
                                  child: Text(
                                    '${e.value}',
                                    textAlign: TextAlign.end,
                                  ),
                                ),
                              ))
                          .toList(),
                    ),
                  ),
                ],
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      cart.add(product);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${product.title} sepete eklendi'),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add_shopping_cart),
                    label: const Text('Sepete Ekle'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _prettify(String key) {
    final s = key.replaceAll('_', ' ');
    return s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
  }
}
