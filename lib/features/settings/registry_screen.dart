import 'package:flutter/material.dart';

import '../../widgets/simple_page.dart';

class RegistryScreen extends StatelessWidget {
  const RegistryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimplePage(
      title: "Baby Registry",
      icon: "🎁",
      text: "Wishlist for gifting and baby registry.",
    );
  }
}
