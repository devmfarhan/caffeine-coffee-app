import 'package:flutter/material.dart';
import '../models/coffee_model.dart';

class CartItem {
  final CoffeeModel coffee;
  int quantity;

  CartItem({required this.coffee, this.quantity = 1});
}

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();
  int get itemCount => _items.values.fold(0, (sum, i) => sum + i.quantity);

  double get totalPrice =>
      _items.values.fold(0, (sum, i) => sum + (i.coffee.price * i.quantity));

  bool isInCart(String coffeeId) => _items.containsKey(coffeeId);

  void addToCart(CoffeeModel coffee) {
    if (_items.containsKey(coffee.id)) {
      _items[coffee.id]!.quantity++;
    } else {
      _items[coffee.id] = CartItem(coffee: coffee);
    }
    notifyListeners();
  }

  void removeFromCart(String coffeeId) {
    _items.remove(coffeeId);
    notifyListeners();
  }

  void decreaseQuantity(String coffeeId) {
    if (_items.containsKey(coffeeId)) {
      if (_items[coffeeId]!.quantity > 1) {
        _items[coffeeId]!.quantity--;
      } else {
        _items.remove(coffeeId);
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}