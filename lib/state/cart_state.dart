import 'package:flutter/foundation.dart';

import '../models/product.dart';

/// A single line in the cart: a product plus its quantity.
class CartLine {
  final Product product;
  int quantity;

  CartLine({required this.product, this.quantity = 1});

  double get lineTotal => product.price * quantity;
}

/// Holds the shopping cart and exposes a running total.
class CartState extends ChangeNotifier {
  final List<CartLine> _lines = [];

  List<CartLine> get lines => List.unmodifiable(_lines);

  int get itemCount =>
      _lines.fold(0, (sum, line) => sum + line.quantity);

  double get subtotal =>
      _lines.fold(0, (sum, line) => sum + line.lineTotal);

  void add(Product product, {int quantity = 1}) {
    final existing = _lines.where((l) => l.product.name == product.name);
    if (existing.isNotEmpty) {
      existing.first.quantity += quantity;
    } else {
      _lines.add(CartLine(product: product, quantity: quantity));
    }
    notifyListeners();
  }

  void remove(Product product) {
    _lines.removeWhere((l) => l.product.name == product.name);
    notifyListeners();
  }

  void clear() {
    _lines.clear();
    notifyListeners();
  }
}
