import 'package:flutter/material.dart';

import '../../widgets/simple_page.dart';

class NearbyScreen extends StatelessWidget {
  const NearbyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimplePage(
      title: "Nearby Branches",
      icon: "📍",
      text: "Nearby branch list with stock badge.",
    );
  }
}
