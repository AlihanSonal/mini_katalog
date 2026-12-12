import 'package:flutter/material.dart';

import '../core/app_routes.dart';
import '../models/cart_model.dart';

/// AppBar'da gösterilen, ürün sayısı rozetli sepet butonu.
class CartButton extends StatelessWidget {
  const CartButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: cart,
      builder: (context, _) => IconButton(
        tooltip: 'Sepet',
        onPressed: () => Navigator.pushNamed(context, AppRoutes.cart),
        icon: Badge(
          isLabelVisible: cart.totalCount > 0,
          label: Text('${cart.totalCount}'),
          child: const Icon(Icons.shopping_cart_outlined),
        ),
      ),
    );
  }
}
