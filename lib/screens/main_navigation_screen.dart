import 'package:flutter/material.dart';

import '../controls/app_bottom_nav.dart';
import 'booking_screen.dart';
import 'cart_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'services_screen.dart';
import 'wishlist_screen.dart';

/// Syllabus Topic: CE935 Unit-2 (Bottom Navigation Bar & Scaffold)
/// Unit-4 (IndexedStack for state-preserving multi-child layout)
/// Unified Main Navigation Shell for Creation Car Care
class MainNavigationScreen extends StatefulWidget {
  final int initialIndex;

  const MainNavigationScreen({super.key, this.initialIndex = 0});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  late int _currentIndex;
  final List<int> _tabHistory = [];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _tabHistory.add(_currentIndex);
  }

  // Handle tab switching cleanly via setState & record history
  void _onTabSelected(int index) {
    if (_currentIndex == index) return;
    setState(() {
      _currentIndex = index;
      _tabHistory.remove(index);
      _tabHistory.add(index);
    });
  }

  void _handleBack() {
    if (_tabHistory.length > 1) {
      setState(() {
        _tabHistory.removeLast();
        _currentIndex = _tabHistory.last;
      });
    } else if (_currentIndex != 0) {
      setState(() {
        _currentIndex = 0;
        _tabHistory.clear();
        _tabHistory.add(0);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // 6 Main Root Screens with isTab: true so they don't create duplicate bottom bars
    final List<Widget> screens = [
      const HomeScreen(isTab: true),
      const ServicesScreen(isTab: true),
      const CartScreen(isTab: true),
      const WishlistScreen(isTab: true),
      const BookingScreen(isTab: true),
      const ProfileScreen(isTab: true),
    ];

    return PopScope(
      canPop: _currentIndex == 0 && _tabHistory.length <= 1,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        _handleBack();
      },
      child: Scaffold(
        // IndexedStack preserves scroll position & state of each tab
        body: IndexedStack(
          index: _currentIndex,
          children: screens,
        ),
        bottomNavigationBar: AppBottomNav(
          selectedIndex: _currentIndex,
          onTabSelected: _onTabSelected,
        ),
      ),
    );
  }
}
