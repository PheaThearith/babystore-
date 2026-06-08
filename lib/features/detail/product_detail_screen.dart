import 'package:flutter/material.dart';

import '../../models/product.dart';
import '../../state/app_scope.dart';
import '../../theme/app_colors.dart';
import '../../utils/formatters.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int quantity = 1;
  String selectedSize = "S";
  String selectedColor = "Blue";

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final favorites = AppScope.of(context).favorites;
    final cart = AppScope.of(context).cart;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Detail"),
        actions: [
          ListenableBuilder(
            listenable: favorites,
            builder: (context, _) {
              final isFav = favorites.isFavorite(product);
              return IconButton(
                onPressed: () => favorites.toggle(product),
                icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildImageGallery(product),
            const SizedBox(height: 20),
            Text(
              product.name,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.orange, size: 20),
                const SizedBox(width: 4),
                Text("${product.rating}"),
                const SizedBox(width: 12),
                Text("Age: ${product.age}"),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Text(
                  Formatters.price(product.price),
                  style: const TextStyle(
                    fontSize: 26,
                    color: AppColors.pinkDeep,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  Formatters.price(product.oldPrice),
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            buildOptionTitle("Size"),
            buildChoiceChips(["S", "M", "L"], selectedSize, (value) {
              setState(() => selectedSize = value);
            }),
            const SizedBox(height: 18),
            buildOptionTitle("Color"),
            buildChoiceChips(["Blue", "Pink", "Mint", "Cream"], selectedColor,
                (value) {
              setState(() => selectedColor = value);
            }),
            const SizedBox(height: 18),
            buildQuantitySelector(),
            const SizedBox(height: 28),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    onPressed: () {
                      cart.add(product, quantity: quantity);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("${product.name} added to cart"),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                    icon: const Icon(Icons.shopping_cart),
                    label: const Text("Add to Cart"),
                  ),
                ),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: () => favorites.toggle(product),
                  child: Container(
                    height: 54,
                    width: 54,
                    decoration: BoxDecoration(
                      color: AppColors.pinkSoft,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: ListenableBuilder(
                      listenable: favorites,
                      builder: (context, _) => Icon(
                        favorites.isFavorite(product)
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: Colors.pink,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildImageGallery(Product product) {
    return Container(
      height: 280,
      decoration: BoxDecoration(
        color: AppColors.blueTint,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Center(
        child: Text(product.image, style: const TextStyle(fontSize: 120)),
      ),
    );
  }

  Widget buildOptionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget buildChoiceChips(
    List<String> options,
    String selected,
    void Function(String) onSelected,
  ) {
    return Wrap(
      spacing: 10,
      children: options.map((item) {
        final isSelected = item == selected;
        return ChoiceChip(
          selected: isSelected,
          label: Text(item),
          selectedColor: AppColors.seed,
          backgroundColor: Colors.white,
          onSelected: (_) => onSelected(item),
        );
      }).toList(),
    );
  }

  Widget buildQuantitySelector() {
    return Row(
      children: [
        const Text(
          "Quantity",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const Spacer(),
        IconButton(
          onPressed: () {
            if (quantity > 1) setState(() => quantity--);
          },
          icon: const Icon(Icons.remove_circle_outline),
        ),
        Text(
          "$quantity",
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        IconButton(
          onPressed: () => setState(() => quantity++),
          icon: const Icon(Icons.add_circle_outline),
        ),
      ],
    );
  }
}
