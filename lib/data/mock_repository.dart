import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/branch.dart';
import '../models/product.dart';
import '../models/review.dart';

/// Loads data from the bundled `assets/mock/*.json` files.
///
/// In a real app you'd swap this implementation for one that talks to an
/// HTTP API — the rest of the app only depends on the public methods here.
class MockRepository {
  const MockRepository();

  Future<List<Product>> loadProducts() async {
    final raw = await rootBundle.loadString('assets/mock/items.json');
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => Product.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<Branch>> loadBranches() async {
    final raw = await rootBundle.loadString('assets/mock/branches.json');
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => Branch.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<Review>> loadReviews() async {
    final raw = await rootBundle.loadString('assets/mock/reviews.json');
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => Review.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
