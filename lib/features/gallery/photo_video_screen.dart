import 'package:flutter/material.dart';

import '../../widgets/simple_page.dart';

class PhotoVideoScreen extends StatelessWidget {
  const PhotoVideoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimplePage(
      title: "Photos / Videos",
      icon: "🎥",
      text: "Product demo videos, stroller assembly, and image gallery.",
    );
  }
}
