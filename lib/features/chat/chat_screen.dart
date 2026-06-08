import 'package:flutter/material.dart';

import '../../widgets/simple_page.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimplePage(
      title: "Chat Support",
      icon: "💬",
      text: "Store support chat screen.",
    );
  }
}
