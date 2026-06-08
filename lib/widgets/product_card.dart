import 'package:flutter/material.dart';

import '../models/product.dart';
import '../state/app_scope.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/formatters.dart';

/// Grid card for a single product. The heart toggles favourite state.
class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final favorites = AppScope.of(context).favorites;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: ListenableBuilder(
              listenable: favorites,
              builder: (context, _) {
                final isFav = favorites.isFavorite(product);
                return GestureDetector(
                  onTap: () => favorites.toggle(product),
                  child: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.pink : Colors.pink.shade200,
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: Center(
              child: Text(product.image, style: const TextStyle(fontSize: 54)),
            ),
          ),
          Text(
            product.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.cardTitle,
          ),
          const SizedBox(height: 4),
          Text(product.category, style: AppTextStyles.muted),
          const SizedBox(height: 6),
          Row(
            children: [
              Text(Formatters.price(product.price), style: AppTextStyles.price),
              const SizedBox(width: 8),
              Text(
                Formatters.price(product.oldPrice),
                style: AppTextStyles.oldPrice,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
