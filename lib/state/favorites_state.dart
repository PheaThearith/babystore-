import 'package:flutter/foundation.dart';

import '../models/product.dart';

/// Tracks which products are favourited. Keyed by product name (the mock data
/// has no ids). Notifies listeners so hearts and the wishlist stay in sync.
class FavoritesState extends ChangeNotifier {
  final Set<String> _names = <String>{};

  bool isFavorite(Product product) => _names.contains(product.name);

  void toggle(Product product) {
    if (!_names.remove(product.name)) {
      _names.add(product.name);
    }
    notifyListeners();
  }

  List<Product> favoritesOf(List<Product> all) =>
      all.where((p) => _names.contains(p.name)).toList();
}
