import 'package:flutter/widgets.dart';

import 'cart_state.dart';
import 'catalog_state.dart';
import 'favorites_state.dart';

/// Dependency-free way to reach app state from any widget:
/// `AppScope.of(context).cart`, `.favorites`, `.catalog`.
///
/// [cart] and [favorites] are [ChangeNotifier]s — wrap reactive UI in a
/// `ListenableBuilder` listening to the one you care about.
class AppScope extends InheritedWidget {
  final CatalogState catalog;
  final CartState cart;
  final FavoritesState favorites;

  const AppScope({
    super.key,
    required this.catalog,
    required this.cart,
    required this.favorites,
    required super.child,
  });

  static AppScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'No AppScope found in context');
    return scope!;
  }

  @override
  bool updateShouldNotify(AppScope oldWidget) =>
      catalog != oldWidget.catalog ||
      cart != oldWidget.cart ||
      favorites != oldWidget.favorites;
}
