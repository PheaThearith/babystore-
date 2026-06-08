# Baby Store

The original single-file `main.dart` (~1230 lines) refactored into a clean,
feature-first Flutter project structure.

## Run

```bash
flutter pub get
flutter run
```

> Requires Flutter 3.10+ (uses `ListenableBuilder` and Material 3).

## Structure

```
lib/
  main.dart                 # entry point: loads mock data, then runApp
  app.dart                  # MaterialApp + theme + router + state (AppScope)
  theme/
    app_colors.dart         # every colour used in the app
    app_theme.dart          # ThemeData.light
    app_text_styles.dart    # shared TextStyles
  router/
    app_router.dart         # named routes + onGenerateRoute
  models/                   # plain Dart data classes
    product.dart
    branch.dart
    review.dart
  data/
    mock_repository.dart    # loads from assets/mock/*.json
  state/                    # notifiers / inherited scope
    catalog_state.dart      # loaded products/branches/reviews
    cart_state.dart         # ChangeNotifier
    favorites_state.dart    # ChangeNotifier
    app_scope.dart          # InheritedWidget -> AppScope.of(context)
  features/
    home/      main_page.dart (bottom-nav shell), home_screen.dart
    category/  category_screen.dart
    detail/    product_detail_screen.dart
    favorites/ favorite_screen.dart
    cart/      cart_screen.dart, success_screen.dart
    map/ nearby/ promotions/ booking/ chat/ reviews/ gallery/   (SimplePage screens)
    settings/  more_screen.dart, registry_screen.dart
  widgets/                  # reusable widgets
    product_card.dart
    simple_page.dart
    section_title.dart
  utils/
    formatters.dart         # price formatting
assets/
  images/  icons/
  mock/
    items.json              # was the hard-coded `products` list
    branches.json
    reviews.json
```

## What changed vs the original

- **No external packages.** State is exposed through a small `AppScope`
  `InheritedWidget` plus two `ChangeNotifier`s (`CartState`, `FavoritesState`).
  Reactive UI uses the built-in `ListenableBuilder`.
- **Mock data moved to JSON.** The hard-coded `products` list became
  `assets/mock/items.json`, loaded once at startup by `MockRepository` into
  `CatalogState`. Screens read it synchronously via `AppScope.of(context)`.
- **State is now wired** (previously the buttons were static):
  - Tapping a heart anywhere toggles the favourite; the Wishlist tab reflects it.
  - "Add to Cart" on the detail page adds the item; the Cart tab shows live
    line items and a running total.
- **Behaviour preserved** for everything else, including the pastel theme,
  layouts, and the "Dummy Checkout" → success flow.
