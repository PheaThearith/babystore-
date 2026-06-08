import 'package:flutter/material.dart';

import '../features/cart/success_screen.dart';
import '../features/detail/product_detail_screen.dart';
import '../features/home/main_page.dart';
import '../models/product.dart';

/// Central route table. Most in-app navigation still uses imperative
/// `Navigator.push`, but named routes give a single, documented entry point.
class AppRouter {
  AppRouter._();

  static const String home = '/';
  static const String detail = '/detail';
  static const String success = '/success';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const MainPage());

      case detail:
        final product = settings.arguments as Product;
        return MaterialPageRoute(
          builder: (_) => ProductDetailScreen(product: product),
        );

      case success:
        return MaterialPageRoute(builder: (_) => const SuccessScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route for ${settings.name}')),
          ),
        );
    }
  }
}
