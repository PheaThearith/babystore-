import 'package:flutter/material.dart';

import '../../state/app_scope.dart';
import '../../state/cart_state.dart';
import '../../theme/app_colors.dart';
import '../../utils/formatters.dart';
import 'success_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = AppScope.of(context).cart;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: ListenableBuilder(
          listenable: cart,
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Cart & Checkout",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 18),
                if (cart.lines.isEmpty)
                  const Expanded(
                    child: Center(
                      child: Text(
                        "Your cart is empty.\nAdd products from their detail page.",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  )
                else ...[
                  Expanded(
                    child: ListView(
                      children: cart.lines
                          .map((line) => CartItemTile(line: line))
                          .toList(),
                    ),
                  ),
                  _CartSummary(cart: cart),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class CartItemTile extends StatelessWidget {
  final CartLine line;

  const CartItemTile({super.key, required this.line});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Text(line.product.image, style: const TextStyle(fontSize: 46)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  line.product.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(Formatters.price(line.product.price)),
              ],
            ),
          ),
          Text("x${line.quantity}"),
        ],
      ),
    );
  }
}

class _CartSummary extends StatelessWidget {
  final CartState cart;

  const _CartSummary({required this.cart});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.greenTint,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          _row("Subtotal", Formatters.price(cart.subtotal)),
          _row("Shipping", "Free"),
          const Divider(),
          _row("Total", Formatters.price(cart.subtotal), bold: true),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SuccessScreen()),
                );
              },
              child: const Text("Dummy Checkout"),
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String title, String value, {bool bold = false}) {
    final style = TextStyle(
      fontWeight: bold ? FontWeight.bold : FontWeight.normal,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(title, style: style),
          const Spacer(),
          Text(value, style: style),
        ],
      ),
    );
  }
}
