import 'package:flutter/material.dart';
import '../models/product.dart';

class ShopProvider extends ChangeNotifier {
  List<Product> _products = [
    Product(id: 1, name: "Apple Uz Garden", image: "assets/images/apple.png", price: 10200),
    Product(id: 2, name: "Pear Uz Garden", image: "assets/images/pear.png", price: 11000),
    Product(id: 3, name: "Peach Uz Garden", image: "assets/images/peach.png", price: 11000),
    Product(id: 4, name: "Grape Uz Garden", image: "assets/images/grape.png", price: 11000),
  ];

  List<Product> _cart = [];

  List<Product> get products => _products;
  List<Product> get cart => _cart;

  List<Product> get likedProducts =>
      _products.where((p) => p.isLiked).toList();

  // ADD TO CART
  void addToCart(Product product) {
    if (_cart.contains(product)) {
      product.quantity++;
    } else {
      _cart.add(product);
    }
    notifyListeners();
  }

  // REMOVE FROM CART
  void removeFromCart(Product product) {
    _cart.remove(product);
    product.quantity = 1;
    notifyListeners();
  }

  // INCREMENT
  void increment(Product product) {
    product.quantity++;
    notifyListeners();
  }

  // DECREMENT
  void decrement(Product product) {
    if (product.quantity > 1) {
      product.quantity--;
    }
    notifyListeners();
  }

  // TOGGLE LIKE
  void toggleLike(Product product) {
    product.isLiked = !product.isLiked;
    notifyListeners();
  }

  // CLEAR CART (DELETE BUTTON)
  void clearCart() {
    for (var item in _cart) {
      item.quantity = 1;
    }
    _cart.clear();
    notifyListeners();
  }

  double get totalPrice {
    double total = 0;
    for (var item in _cart) {
      total += item.price * item.quantity;
    }
    return total;
  }
}