import 'package:flutter/material.dart';

import '../resources/app_colors.dart';
import '../screens/help_support_screen.dart';
import '../screens/login_screen.dart';
import '../screens/main_navigation_screen.dart';
import '../screens/vehicles_screen.dart';

/// Syllabus Topic: CE935 Unit-2 "Widgets: Appbar, Bottom Navigation Bar, Drawer"
/// Student-level reusable Drawer widget for Creation Car Care
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  // Logout confirmation dialog (Syllabus Unit-3: AlertDialog)
  void _confirmLogout(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.logout, color: Colors.red),
            SizedBox(width: 8),
            Text('Logout Confirmation', style: TextStyle(fontSize: 16)),
          ],
        ),
        content: const Text(
          'Are you sure you want to logout from Creation Car Care?',
          style: TextStyle(fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {
              Navigator.pop(dialogContext); // Close dialog
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
            child: const Text('Logout', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _navigateToTab(BuildContext context, int tabIndex) {
    Navigator.pop(context); // Close Drawer
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            MainNavigationScreen(initialIndex: tabIndex),
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // 1. User Header (Syllabus: UserAccountsDrawerHeader)
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            currentAccountPicture: CircleAvatar(
              backgroundColor: AppColors.primaryOrange,
              child: const Text(
                'DL',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            accountName: const Text(
              'Dev Limbasiya',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            accountEmail: const Row(
              children: [
                Icon(Icons.phone, size: 12, color: Colors.white70),
                SizedBox(width: 4),
                Text(
                  '+91 98765 43210',
                  style: TextStyle(fontSize: 12, color: Colors.white70),
                ),
              ],
            ),
          ),

          // 2. Navigation Menu Items
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildDrawerItem(
                  icon: Icons.home_outlined,
                  title: 'Home',
                  onTap: () => _navigateToTab(context, 0),
                ),
                _buildDrawerItem(
                  icon: Icons.auto_awesome_outlined,
                  title: 'Our Services',
                  onTap: () => _navigateToTab(context, 1),
                ),
                _buildDrawerItem(
                  icon: Icons.calendar_today_outlined,
                  title: 'My Bookings',
                  onTap: () => _navigateToTab(context, 4),
                ),
                _buildDrawerItem(
                  icon: Icons.shopping_bag_outlined,
                  title: 'My Cart',
                  onTap: () => _navigateToTab(context, 2),
                ),
                _buildDrawerItem(
                  icon: Icons.favorite_border,
                  title: 'My Wishlist',
                  onTap: () => _navigateToTab(context, 3),
                ),
                _buildDrawerItem(
                  icon: Icons.directions_car_outlined,
                  title: 'My Vehicles',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const VehiclesScreen()),
                    );
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.person_outline,
                  title: 'My Profile',
                  onTap: () => _navigateToTab(context, 5),
                ),
                const Divider(),
                _buildDrawerItem(
                  icon: Icons.help_outline,
                  title: 'Help & Support',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const HelpSupportScreen()),
                    );
                  },
                ),
              ],
            ),
          ),

          // 3. Logout Item at Bottom
          const Divider(height: 1),
          Material(
            color: Colors.transparent,
            child: ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text(
                'Logout',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              onTap: () => _confirmLogout(context),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  // Reusable ListTile Helper for Drawer
  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: ListTile(
        leading: Icon(icon, color: Colors.black87, size: 22),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}
