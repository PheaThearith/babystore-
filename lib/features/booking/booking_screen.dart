import 'package:flutter/material.dart';

import '../../widgets/simple_page.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimplePage(
      title: "Booking",
      icon: "👩‍⚕️",
      text: "Pediatric / lactation consult slot picker.",
    );
  }
}
