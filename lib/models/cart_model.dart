import 'package:flutter/foundation.dart';

import 'product_extensions.dart';
import 'product_model.dart';

class CartItem {
  final Data product;
  int quantity;
  CartItem(this.product, this.quantity);
}

class CartModel extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);
  bool get isEmpty => _items.isEmpty;
  int get totalCount => _items.fold(0, (s, i) => s + i.quantity);
  double get totalPrice =>
      _items.fold(0.0, (s, i) => s + i.product.priceValue * i.quantity);
  String? get currency => _items.isEmpty ? null : _items.first.product.currency;

  void add(Data p) {
    final index = _items.indexWhere((i) => i.product.uid == p.uid);
    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(p, 1));
    }
    notifyListeners();
  }

  void decrease(Data p) {
    final index = _items.indexWhere((i) => i.product.uid == p.uid);
    if (index < 0) return;
    if (_items[index].quantity > 1) {
      _items[index].quantity--;
    } else {
      _items.removeAt(index);
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

/// Uygulama genelinde tek sepet nesnesi (eğitim için basit tutuldu).
final CartModel cart = CartModel();
