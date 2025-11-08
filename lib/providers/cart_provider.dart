import 'package:flutter/material.dart';
import '../models/menu_item.dart';

class CartProvider extends ChangeNotifier {
  final Map<int, int> _cart = {}; // key: menuId, value: quantity
  Map<int, int> get cart => _cart;

  void addItem(MenuItem item) {
    _cart.update(item.id, (qty) => qty + 1, ifAbsent: () => 1);
    notifyListeners();
  }

  void removeItem(MenuItem item) {
    if (!_cart.containsKey(item.id)) return;
    if (_cart[item.id]! > 1) {
      _cart.update(item.id, (qty) => qty - 1);
    } else {
      _cart.remove(item.id);
    }
    notifyListeners();
  }

  void removeAll(MenuItem item) {
    _cart.remove(item.id);
    notifyListeners();
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  double get totalPrice => _cart.entries.fold(
        0,
        (sum, entry) => sum + (entry.value * _getPrice(entry.key)),
      );

  double _getPrice(int id) => 0;
}
