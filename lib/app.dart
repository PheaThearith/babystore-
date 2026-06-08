import 'package:flutter/material.dart';

import 'router/app_router.dart';
import 'state/app_scope.dart';
import 'state/cart_state.dart';
import 'state/catalog_state.dart';
import 'state/favorites_state.dart';
import 'theme/app_theme.dart';

/// Root widget. Holds the long-lived state objects and wires up the
/// [MaterialApp] with theme + router. State is exposed to the tree via
/// [AppScope].
class BabyStoreApp extends StatefulWidget {
  final CatalogState catalog;

  const BabyStoreApp({super.key, required this.catalog});

  @override
  State<BabyStoreApp> createState() => _BabyStoreAppState();
}

class _BabyStoreAppState extends State<BabyStoreApp> {
  final CartState _cart = CartState();
  final FavoritesState _favorites = FavoritesState();

  @override
  void dispose() {
    _cart.dispose();
    _favorites.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      catalog: widget.catalog,
      cart: _cart,
      favorites: _favorites,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Baby Store',
        theme: AppTheme.light,
        initialRoute: AppRouter.home,
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );
  }
}
