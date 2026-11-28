import 'package:flutter/material.dart';

import '../resources/app_colors.dart';

/// Figma Image 1 Screen 3: Admin Notifications
class AdminNotificationsScreen extends StatelessWidget {
  const AdminNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('All notifications marked as read')),
              );
            },
            child: const Text(
              'Mark all read',
              style: TextStyle(
                color: AppColors.primaryOrange,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // TODAY Section
          const Text(
            'TODAY',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Color(0xFF94A3B8),
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 10),

          // 1. New Booking Received
          _buildNotificationCard(
            borderColor: const Color(0xFF10B981),
            icon: Icons.calendar_today_outlined,
            iconBgColor: const Color(0xFFECFDF5),
            iconColor: const Color(0xFF10B981),
            title: 'New Booking Received! 🎉',
            time: 'Just now',
            body: 'Dev Limbasiya booked Ceramic Coating.\nAmount: ₹4,399 (Paid)',
          ),
          const SizedBox(height: 12),

          // 2. Booking Cancelled
          _buildNotificationCard(
            borderColor: const Color(0xFFEF4444),
            icon: Icons.cancel_outlined,
            iconBgColor: const Color(0xFFFEF2F2),
            iconColor: const Color(0xFFEF4444),
            title: 'Booking Cancelled',
            time: '15 mins ago',
            body: 'Rahul Patel cancelled booking #CCC-902.\nAction Required: Process Refund',
          ),
          const SizedBox(height: 12),

          // 3. New Support Ticket
          _buildNotificationCard(
            borderColor: const Color(0xFFF59E0B),
            icon: Icons.chat_bubble_outline,
            iconBgColor: const Color(0xFFFFFBEB),
            iconColor: const Color(0xFFF59E0B),
            title: 'New Support Ticket',
            time: '3 hours ago',
            body: 'Customer asked: "How long does PPF take?"\nReply Now',
          ),
          const SizedBox(height: 24),

          // YESTERDAY Section
          const Text(
            'YESTERDAY',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Color(0xFF94A3B8),
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 10),

          // 4. Daily Report Generated
          _buildNotificationCard(
            borderColor: const Color(0xFF64748B),
            icon: Icons.bar_chart_rounded,
            iconBgColor: const Color(0xFFF1F5F9),
            iconColor: const Color(0xFF475569),
            title: 'Daily Report Generated 📊',
            time: '08:00 PM',
            body: 'You had 12 completed bookings yesterday.\nTotal Revenue: ₹45,599',
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationCard({
    required Color borderColor,
    required IconData icon,
    required Color iconBgColor,
    required Color iconColor,
    required String title,
    required String time,
    required String body,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor.withValues(alpha: 0.4), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconBgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      time,
                      style: const TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: const TextStyle(fontSize: 12, color: Color(0xFF475569), height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
