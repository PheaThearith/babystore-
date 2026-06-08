import '../models/branch.dart';
import '../models/product.dart';
import '../models/review.dart';

/// Immutable container for everything loaded from the repository at startup.
/// Screens read [products] / [branches] / [reviews] synchronously.
class CatalogState {
  final List<Product> products;
  final List<Branch> branches;
  final List<Review> reviews;

  const CatalogState({
    required this.products,
    required this.branches,
    required this.reviews,
  });
}
