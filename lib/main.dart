import 'package:flutter/material.dart';

import 'app.dart';
import 'data/mock_repository.dart';
import 'state/catalog_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load mock data from assets/mock/*.json before the first frame so screens
  // can read it synchronously.
  const repository = MockRepository();
  final catalog = CatalogState(
    products: await repository.loadProducts(),
    branches: await repository.loadBranches(),
    reviews: await repository.loadReviews(),
  );

  runApp(BabyStoreApp(catalog: catalog));
}
