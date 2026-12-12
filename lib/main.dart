import 'package:flutter/material.dart';

import 'core/app_routes.dart';
import 'core/app_theme.dart';
import 'views/cart_view.dart';

import 'views/product_detail_view.dart';
import 'views/product_list_view.dart';

void main() => runApp(const MiniKatalogApp());

class MiniKatalogApp extends StatelessWidget {
  const MiniKatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const ProductListView(),
      routes: {
        
        
        AppRoutes.detail: (context) => const ProductDetailView(),
        AppRoutes.cart: (context) => const CartView(),
      },
    );
  }
}
