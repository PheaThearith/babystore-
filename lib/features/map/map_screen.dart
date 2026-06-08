import 'package:flutter/material.dart';

import '../../widgets/simple_page.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimplePage(
      title: "Map",
      icon: "🗺️",
      text: "Show baby store branches on map.",
    );
  }
}
