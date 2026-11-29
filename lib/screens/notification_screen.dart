import 'package:flutter/material.dart';

import '../resources/app_colors.dart';
import 'booking_screen.dart';
import 'home_screen.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // 1. Booking Confirmed Notification -> Redirects to BookingScreen
          _buildNotificationCard(
            context: context,
            icon: Icons.check_circle_outline,
            iconBgColor: const Color(0xFFE5FAF2),
            iconColor: Colors.green,
            title: 'Booking Confirmed! 🎉',
            message: 'Your slot for 29 Nov is confirmed.',
            timeAgo: 'Just now',
            destination: const BookingScreen(),
          ),

          // 2. Offer Notification -> Redirects to HomeScreen
          _buildNotificationCard(
            context: context,
            icon: Icons.local_offer_outlined,
            iconBgColor: const Color(0xFFFFF3E2),
            iconColor: AppColors.primaryOrange,
            title: 'Winter Car Care Fest ❄️',
            message: 'Use code WINTER25 or WINTERPPF30 for up to 30% OFF on PPF & winter detailing.',
            timeAgo: '2 hours ago',
            destination: const HomeScreen(),
          ),

          // 3. Car Ready Notification -> Redirects to BookingScreen
          _buildNotificationCard(
            context: context,
            icon: Icons.directions_car_outlined,
            iconBgColor: const Color(0xFFE9F1FF),
            iconColor: Colors.blue,
            title: 'Car is ready for pickup 🚘',
            message: 'Your Hyundai Creta is shining and ready.',
            timeAgo: 'Yesterday',
            destination: const BookingScreen(),
          ),
        ],
      ),
    );
  }

  // Common Widget for Notification Card
  Widget _buildNotificationCard({
    required BuildContext context,
    required IconData icon,
    required Color iconBgColor,
    required Color iconColor,
    required String title,
    required String message,
    required String timeAgo,
    required Widget destination,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12.0),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => destination),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon Container
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconBgColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(width: 12),

              // Title and Description Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      message,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),

              // Time Ago (Right-aligned)
              Text(
                timeAgo,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: timeAgo == 'Just now'
                      ? FontWeight.bold
                      : FontWeight.normal,
                  color: timeAgo == 'Just now'
                      ? AppColors.primaryOrange
                      : Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}