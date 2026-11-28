import 'package:flutter/material.dart';

import '../models/booking_model.dart';
import '../resources/app_colors.dart';
import '../services/database_service.dart';
import 'admin_notifications.dart';
import 'admin_settings.dart';
import 'all_bookings.dart';
import 'category_management.dart';
import 'manage_booking.dart';
import 'manage_offers.dart';
import 'manage_services.dart';
import 'manage_users.dart';
import 'reports.dart';
import 'transactions.dart';

/// Figma Image 1 Screen 2: Master Admin Dashboard
class AdminDashboardScreen extends StatelessWidget {
  final bool isTab;
  final ValueChanged<int>? onSwitchTab;

  const AdminDashboardScreen({
    super.key,
    this.isTab = false,
    this.onSwitchTab,
  });

  @override
  Widget build(BuildContext context) {
    // 8 Management Hub Modules
    final modules = [
      {
        'title': 'Users',
        'subtitle': 'Manage Clients',
        'icon': Icons.people_outline_rounded,
        'color': const Color(0xFFEFF6FF),
        'iconColor': const Color(0xFF3B82F6),
        'action': () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ManageUsersScreen()),
            ),
      },
      {
        'title': 'Bookings',
        'subtitle': 'Live Tracking',
        'icon': Icons.calendar_today_outlined,
        'color': const Color(0xFFFFEDD5),
        'iconColor': AppColors.primaryOrange,
        'action': () {
          if (onSwitchTab != null) {
            onSwitchTab!(1);
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AllBookingsScreen()),
            );
          }
        },
      },
      {
        'title': 'Services',
        'subtitle': 'Add / Edit Wash',
        'icon': Icons.auto_awesome_outlined,
        'color': const Color(0xFFDCFCE7),
        'iconColor': const Color(0xFF10B981),
        'action': () {
          if (onSwitchTab != null) {
            onSwitchTab!(2);
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ManageServicesScreen()),
            );
          }
        },
      },
      {
        'title': 'Categories',
        'subtitle': 'Group Services',
        'icon': Icons.category_outlined,
        'color': const Color(0xFFEDE9FE),
        'iconColor': const Color(0xFF7C3AED),
        'action': () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => const CategoryManagementScreen()),
            ),
      },
      {
        'title': 'Offers',
        'subtitle': 'Promo Codes',
        'icon': Icons.local_offer_outlined,
        'color': const Color(0xFFFFF1F2),
        'iconColor': const Color(0xFFE11D48),
        'action': () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ManageOffersScreen()),
            ),
      },
      {
        'title': 'Payments',
        'subtitle': 'Transactions',
        'icon': Icons.account_balance_wallet_outlined,
        'color': const Color(0xFFE0F2FE),
        'iconColor': const Color(0xFF0284C7),
        'action': () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => const PaymentTransactionsScreen()),
            ),
      },
      {
        'title': 'Reports',
        'subtitle': 'Sales & Charts',
        'icon': Icons.bar_chart_rounded,
        'color': const Color(0xFFF3E8FF),
        'iconColor': const Color(0xFF9333EA),
        'action': () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ReportsScreen()),
            ),
      },
      {
        'title': 'Settings',
        'subtitle': 'Business Profile',
        'icon': Icons.settings_outlined,
        'color': const Color(0xFFF1F5F9),
        'iconColor': const Color(0xFF475569),
        'action': () {
          if (onSwitchTab != null) {
            onSwitchTab!(3);
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AdminSettingsScreen()),
            );
          }
        },
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Top Dark Admin Header Banner
            Container(
              padding: const EdgeInsets.fromLTRB(16, 44, 16, 20),
              decoration: const BoxDecoration(
                color: Color(0xFF0F172A),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Column(
                children: [
                  // Profile Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: AppColors.primaryOrange,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Center(
                                child: Text(
                                  'AD',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Welcome back,',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Color(0xFF94A3B8),
                                    ),
                                  ),
                                  Text(
                                    'Master Admin',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Notification Bell
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const AdminNotificationsScreen(),
                            ),
                          );
                        },
                        child: Stack(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1E293B),
                                borderRadius: BorderRadius.circular(10),
                                border:
                                    Border.all(color: const Color(0xFF334155)),
                              ),
                              child: const Icon(
                                Icons.notifications_none,
                                size: 20,
                                color: Colors.white,
                              ),
                            ),
                            Positioned(
                              right: 6,
                              top: 6,
                              child: Container(
                                width: 7,
                                height: 7,
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Stats Row inside Header (Live Revenue & Pending Bookings from Firestore)
                  StreamBuilder<List<BookingModel>>(
                    stream: DatabaseService.instance.getBookingsStream(),
                    builder: (context, snapshot) {
                      final bookings = snapshot.data ?? [];
                      final totalRevenue = bookings
                          .where((b) => !b.status.toLowerCase().contains('cancel'))
                          .fold<double>(0.0, (sum, b) => sum + b.totalAmount);
                      final pendingCount = bookings
                          .where((b) => !b.isCompletedOrCancelled)
                          .length;

                      return Row(
                        children: [
                          // Revenue Card (Green)
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1E293B),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color(0xFF10B981)
                                      .withValues(alpha: 0.3),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Row(
                                    children: [
                                      Icon(
                                        Icons.currency_rupee,
                                        color: Color(0xFF10B981),
                                        size: 14,
                                      ),
                                      SizedBox(width: 4),
                                      Text(
                                        'Total Revenue',
                                        style: TextStyle(
                                          color: Color(0xFF94A3B8),
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    '₹${totalRevenue.toStringAsFixed(0)}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),

                          // Pending Bookings Card (Orange)
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                if (onSwitchTab != null) {
                                  onSwitchTab!(1);
                                }
                              },
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1E293B),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: AppColors.primaryOrange
                                        .withValues(alpha: 0.5),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Row(
                                      children: [
                                        Icon(
                                          Icons.schedule,
                                          color: AppColors.primaryOrange,
                                          size: 14,
                                        ),
                                        SizedBox(width: 4),
                                        Text(
                                          'Active Bookings',
                                          style: TextStyle(
                                            color: Color(0xFF94A3B8),
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      '${pendingCount.toString().padLeft(2, '0')} Action Req.',
                                      style: const TextStyle(
                                        color: AppColors.primaryOrange,
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 2. Master Management Hub Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Master Management Hub',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // 8 Modules Grid (4 rows x 2 columns)
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: modules.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.75,
                    ),
                    itemBuilder: (context, index) {
                      final m = modules[index];
                      return InkWell(
                        onTap: m['action'] as VoidCallback,
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.02),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(7),
                                decoration: BoxDecoration(
                                  color: m['color'] as Color,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  m['icon'] as IconData,
                                  color: m['iconColor'] as Color,
                                  size: 17,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      m['title'] as String,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      m['subtitle'] as String,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 9,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 24),

                  // 3. Recent Activity Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Recent Activity',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          if (onSwitchTab != null) {
                            onSwitchTab!(1);
                          }
                        },
                        child: const Text(
                          'View All',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryOrange,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Activity 1: Booking Completed
                  _buildActivityCard(
                    icon: Icons.check,
                    iconBg: const Color(0xFFDCFCE7),
                    iconColor: const Color(0xFF10B981),
                    title: 'Booking #CCC-849 Completed',
                    subtitle: 'Payment: ₹4,399 via UPI',
                    time: '10m ago',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ManageBookingScreen(
                            bookingId: 'CCC-849',
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 10),

                  // Activity 2: New User Registered
                  _buildActivityCard(
                    icon: Icons.person_add_alt_1_outlined,
                    iconBg: const Color(0xFFEFF6FF),
                    iconColor: const Color(0xFF3B82F6),
                    title: 'New User Registered',
                    subtitle: 'Dev Limbasiya created an account',
                    time: '1h ago',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ManageUsersScreen(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityCard({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String subtitle,
    required String time,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconBg,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: const TextStyle(fontSize: 10, color: Colors.grey),
          ),
        ],
      ),
    ));
  }
}
