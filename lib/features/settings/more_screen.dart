import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../booking/booking_screen.dart';
import '../chat/chat_screen.dart';
import '../gallery/photo_video_screen.dart';
import '../map/map_screen.dart';
import '../nearby/nearby_screen.dart';
import '../promotions/promotion_screen.dart';
import '../reviews/review_screen.dart';
import 'registry_screen.dart';

/// The "More" tab: a list of secondary features.
class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = <List<Object>>[
      ["Map", Icons.map_outlined, const MapScreen()],
      ["Nearby Branches", Icons.location_on_outlined, const NearbyScreen()],
      ["Promotions & Coupons", Icons.card_giftcard, const PromotionScreen()],
      ["Booking", Icons.calendar_month_outlined, const BookingScreen()],
      ["Chat Support", Icons.chat_bubble_outline, const ChatScreen()],
      ["Reviews", Icons.rate_review_outlined, const ReviewScreen()],
      ["Photos / Videos", Icons.video_library_outlined, const PhotoVideoScreen()],
      ["Baby Registry", Icons.favorite_outline, const RegistryScreen()],
    ];

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            "More Features",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 18),
          ...items.map((item) {
            return ListTile(
              tileColor: AppColors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              leading: CircleAvatar(
                backgroundColor: AppColors.pinkSoft,
                child: Icon(item[1] as IconData, color: Colors.pink),
              ),
              title: Text(item[0].toString()),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => item[2] as Widget),
                );
              },
            );
          }),
        ],
      ),
    );
  }
}
