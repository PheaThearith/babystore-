import 'package:flutter/material.dart';

import '../../widgets/simple_page.dart';

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimplePage(
      title: "Reviews",
      icon: "⭐",
      text: "Customer reviews with photo thumbnails.",
    );
  }
}
