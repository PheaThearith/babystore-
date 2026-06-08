import 'package:flutter/material.dart';

import '../../widgets/simple_page.dart';

class PromotionScreen extends StatelessWidget {
  const PromotionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimplePage(
      title: "Promotions & Coupons",
      icon: "🎟️",
      text: "Discounts and free-shipping coupons.",
    );
  }
}
