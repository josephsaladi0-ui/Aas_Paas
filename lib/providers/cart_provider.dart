import 'package:flutter/material.dart';
import 'package:aas_paas/models/product.dart';
import 'package:aas_paas/models/cart_item.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  void addToCart(Product product) {
    final index = _items.indexWhere(
      (item) => item.product.name == product.name,
    );
    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();
  }

  void removeFromCart(Product product) {
    _items.removeWhere((item) => item.product.name == product.name);
    notifyListeners();
  }

  void increaseQty(Product product) {
    print('DEBUG CartProvider: increaseQty called for ${product.name}');
    final index = _items.indexWhere(
      (item) => item.product.name == product.name,
    );
    print('DEBUG CartProvider: Found at index = $index');
    if (index >= 0) {
      print(
        'DEBUG CartProvider: Incrementing qty from ${_items[index].quantity} to ${_items[index].quantity + 1}',
      );
      _items[index].quantity++;
      notifyListeners();
    } else {
      print('DEBUG CartProvider: Product not found in cart!');
    }
  }

  void decreaseQty(Product product) {
    final index = _items.indexWhere(
      (item) => item.product.name == product.name,
    );
    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  int get totalItemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get totalAmount =>
      _items.fold(0, (sum, item) => sum + item.totalPrice);

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
