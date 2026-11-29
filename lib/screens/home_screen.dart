import 'package:flutter/material.dart';

import '../controls/app_bottom_nav.dart';
import '../controls/app_drawer.dart';
import '../models/offer_model.dart';
import '../models/service_model.dart';
import '../models/wishlist_store.dart';
import '../resources/app_colors.dart';
import '../services/api_service.dart';
import '../services/database_service.dart';
import 'cart_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';
import 'service_details_screen.dart';
import 'services_screen.dart';

/// Syllabus Topic: CE935 Unit-2 (Scaffold, AppBar, Drawer, Column, Container)
/// Unit-4 (Layouts: ListView, SingleChildLayout, Responsive Cards)
/// Clean, Production-Grade Home Screen for Creation Car Care
class HomeScreen extends StatefulWidget {
  final bool isTab;

  const HomeScreen({super.key, this.isTab = false});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      // 1. Navigation Drawer (Syllabus Unit-2 Requirement)
      drawer: const AppDrawer(),
      body: const SafeArea(child: HomeContent()),
      // 2. Bottom Navigation Bar (rendered only if not inside MainNavigationScreen)
      bottomNavigationBar:
          widget.isTab ? null : const AppBottomNav(selectedIndex: 0),
    );
  }
}

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  final TextEditingController _searchController = TextEditingController();
  late final Future<List<Map<String, String>>> _carCareTipsFuture =
      ApiService.instance.fetchLiveCarCareTips();

  // ---------------------------------------------------------------------------
  // Home Page Filter & Search States
  // ---------------------------------------------------------------------------
  String _selectedCategory = 'All';
  String _searchQuery = '';
  double _maxPriceFilter = 50000.0;
  String _sortBy = 'Recommended'; // 'Recommended', 'Price: Low to High', 'Price: High to Low', 'Top Rated'

  static const List<String> _categories = [
    'All',
    'Correction',
    'Protection (PPF)',
    'Ceramic Coating',
    'Washing & Spa',
  ];

  // ---------------------------------------------------------------------------
  // Active Winter 2026-27 Offers
  // ---------------------------------------------------------------------------
  final List<Map<String, dynamic>> _festivalOffers = [
    {
      'code': 'WINTER25',
      'badge': 'ACTIVE',
      'badgeColor': const Color(0xFF10B981),
      'title': 'Winter Car Care Fest',
      'discount': 'FLAT 25% OFF',
      'subtitle': 'Special winter discount on Interior Steam Spa, Waxing & Teflon Coat',
      'validity': 'Valid: 29 Nov 2026 - 31 Jan 2027',
      'startDate': '29 Nov 2026',
      'endDate': '31 Jan 2027',
      'isActive': true,
      'gradient': const [Color(0xFFEA580C), Color(0xFFF97316)],
    },
    {
      'code': 'WINTERPPF30',
      'badge': 'ACTIVE',
      'badgeColor': const Color(0xFF10B981),
      'title': 'Winter Frost & PPF Shield',
      'discount': 'UP TO 30% OFF',
      'subtitle': 'Protect paint from winter fog, dew & UV on TPU PPF & 9H Ceramic Shield',
      'validity': 'Valid: 29 Nov 2026 - 31 Jan 2027',
      'startDate': '29 Nov 2026',
      'endDate': '31 Jan 2027',
      'isActive': true,
      'gradient': const [Color(0xFF0284C7), Color(0xFF0EA5E9)],
    },
    {
      'code': 'WINTERGLOW15',
      'badge': 'WINTER DEAL',
      'badgeColor': const Color(0xFF0284C7),
      'title': 'Winter Dew Foam Wash',
      'discount': 'FLAT 15% OFF',
      'subtitle': 'Instant 15% winter savings on Premium Foam Wash & Gloss Detailing',
      'validity': 'Valid: 29 Nov 2026 - 28 Feb 2027',
      'startDate': '29 Nov 2026',
      'endDate': '28 Feb 2027',
      'isActive': true,
      'gradient': const [Color(0xFF0D9488), Color(0xFF14B8A6)],
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool get _hasActiveFilters =>
      _selectedCategory != 'All' ||
      _searchQuery.isNotEmpty ||
      _maxPriceFilter < 50000.0 ||
      _sortBy != 'Recommended';

  void _resetFilters() {
    setState(() {
      _selectedCategory = 'All';
      _searchQuery = '';
      _searchController.clear();
      _maxPriceFilter = 50000.0;
      _sortBy = 'Recommended';
    });
  }

  // ---------------------------------------------------------------------------
  // Master Filter Bottom Sheet (Icons.tune)
  // ---------------------------------------------------------------------------
  void _openFilterBottomSheet() {
    String tempCategory = _selectedCategory;
    double tempPrice = _maxPriceFilter;
    String tempSort = _sortBy;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      backgroundColor: Colors.white,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.tune, color: AppColors.primaryOrange, size: 22),
                            SizedBox(width: 8),
                            Text(
                              'Filter & Sort Services',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                        TextButton(
                          onPressed: () {
                            setModalState(() {
                              tempCategory = 'All';
                              tempPrice = 50000.0;
                              tempSort = 'Recommended';
                            });
                          },
                          child: const Text(
                            'Reset All',
                            style: TextStyle(color: Colors.redAccent, fontSize: 13, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 20),

                    // 1. Category Filter
                    const Text(
                      'Select Category',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black87),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _categories.map((cat) {
                        final isSel = tempCategory == cat;
                        return ChoiceChip(
                          label: Text(cat),
                          selected: isSel,
                          selectedColor: AppColors.primaryOrange,
                          backgroundColor: const Color(0xFFF1F5F9),
                          labelStyle: TextStyle(
                            color: isSel ? Colors.white : Colors.black87,
                            fontSize: 12,
                            fontWeight: isSel ? FontWeight.bold : FontWeight.w500,
                          ),
                          onSelected: (val) {
                            if (val) {
                              setModalState(() => tempCategory = cat);
                            }
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 18),

                    // 2. Budget / Price Range Slider
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Maximum Budget',
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black87),
                        ),
                        Text(
                          'Up to ₹${tempPrice.toInt()}',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryOrange,
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      value: tempPrice,
                      min: 500,
                      max: 50000,
                      divisions: 99,
                      activeColor: AppColors.primaryOrange,
                      inactiveColor: const Color(0xFFFFCC80),
                      label: '₹${tempPrice.toInt()}',
                      onChanged: (val) {
                        setModalState(() => tempPrice = val);
                      },
                    ),
                    const SizedBox(height: 14),

                    // 3. Sort Options
                    const Text(
                      'Sort By',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black87),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        'Recommended',
                        'Price: Low to High',
                        'Price: High to Low',
                        'Top Rated',
                      ].map((s) {
                        final isSel = tempSort == s;
                        return ChoiceChip(
                          label: Text(s),
                          selected: isSel,
                          selectedColor: const Color(0xFF1E293B),
                          backgroundColor: const Color(0xFFF1F5F9),
                          labelStyle: TextStyle(
                            color: isSel ? Colors.white : Colors.black87,
                            fontSize: 11,
                            fontWeight: isSel ? FontWeight.bold : FontWeight.w500,
                          ),
                          onSelected: (val) {
                            if (val) {
                              setModalState(() => tempSort = s);
                            }
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),

                    // Action Buttons
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryOrange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        onPressed: () {
                          setState(() {
                            _selectedCategory = tempCategory;
                            _maxPriceFilter = tempPrice;
                            _sortBy = tempSort;
                          });
                          Navigator.pop(ctx);
                        },
                        child: const Text(
                          'APPLY FILTERS',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Top Header Row (Drawer Menu Button, Responsive Location & Icons)
          Row(
            children: [
              // Drawer Hamburger Menu Button
              Builder(
                builder: (scaffoldContext) => Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: const Icon(Icons.menu, color: Colors.black87, size: 20),
                    tooltip: 'Open Menu',
                    onPressed: () {
                      Scaffold.of(scaffoldContext).openDrawer();
                    },
                  ),
                ),
              ),
              const SizedBox(width: 8),

              // Location Section
              Expanded(
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Color(0xFFFFF3E0),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.location_on,
                        color: AppColors.primaryOrange,
                        size: 16,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Current Location',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Nagrik bank chowk, Rajkot',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),

              // Notification & Profile Icons
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const NotificationScreen(),
                        ),
                      );
                    },
                    child: Stack(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                          ),
                          child: const Icon(
                            Icons.notifications_none,
                            size: 20,
                            color: Colors.black,
                          ),
                        ),
                        Positioned(
                          right: 8,
                          top: 8,
                          child: Container(
                            width: 7,
                            height: 7,
                            decoration: const BoxDecoration(
                              color: AppColors.primaryOrange,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ProfileScreen(),
                        ),
                      );
                    },
                    child: const CircleAvatar(
                      radius: 17,
                      backgroundColor: Colors.black,
                      child: Icon(Icons.person, color: Colors.white, size: 18),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 18),

          // 2. Interactive Search Bar with Live Filter Button
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.02),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TextField(
              controller: _searchController,
              onChanged: (val) {
                setState(() {
                  _searchQuery = val.trim();
                });
              },
              decoration: InputDecoration(
                hintText: 'Search Services (e.g. PPF, Wash, Polish...)',
                hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (_searchQuery.isNotEmpty)
                      IconButton(
                        icon: const Icon(Icons.clear, size: 18, color: Colors.grey),
                        onPressed: () {
                          setState(() {
                            _searchQuery = '';
                            _searchController.clear();
                          });
                        },
                      ),
                    InkWell(
                      onTap: _openFilterBottomSheet,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 6.0),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: _hasActiveFilters ? AppColors.primaryOrange : const Color(0xFFFFF3E0),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.tune,
                            color: _hasActiveFilters ? Colors.white : AppColors.primaryOrange,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // 3. Quick Horizontal Category Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _categories.map((cat) {
                final isSelected = _selectedCategory == cat;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: FilterChip(
                    label: Text(cat),
                    selected: isSelected,
                    showCheckmark: false,
                    selectedColor: AppColors.primaryOrange,
                    backgroundColor: Colors.white,
                    side: BorderSide(
                      color: isSelected ? AppColors.primaryOrange : const Color(0xFFE2E8F0),
                    ),
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontSize: 11,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    ),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    onSelected: (val) {
                      setState(() {
                        _selectedCategory = cat;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 12),

          // 4. Active Filters Status Banner (If filtered)
          if (_hasActiveFilters)
            Container(
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF7ED),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFFFEDD5)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.filter_alt, size: 16, color: AppColors.primaryOrange),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Filtered: $_selectedCategory'
                      '${_maxPriceFilter < 50000 ? " • Max ₹${_maxPriceFilter.toInt()}" : ""}'
                      '${_sortBy != "Recommended" ? " • $_sortBy" : ""}'
                      '${_searchQuery.isNotEmpty ? " • \"$_searchQuery\"" : ""}',
                      style: const TextStyle(fontSize: 11, color: AppColors.primaryOrange, fontWeight: FontWeight.w600),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  GestureDetector(
                    onTap: _resetFilters,
                    child: const Text(
                      'Clear',
                      style: TextStyle(fontSize: 11, color: Colors.red, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),

          // 5. Special Ceramic Coating Dark Banner (Hidden if searching)
          if (_searchQuery.isEmpty && _selectedCategory == 'All') ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF111827),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primaryOrange,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'SPECIAL',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'CERAMIC COATING',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Flat 20% Discount for new users',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 14),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ServicesScreen(initialCategoryIndex: 2),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      elevation: 0,
                    ),
                    child: const Text('Book Now', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],

          // 6. Section Header: Services & Filtered Count
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _hasActiveFilters ? 'Filtered Services' : 'Our Services & Care',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ServicesScreen()),
                  );
                },
                child: const Text(
                  'View All',
                  style: TextStyle(
                    color: AppColors.primaryOrange,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // 7. Live Filtered Services from DatabaseService
          StreamBuilder<List<ServiceModel>>(
            stream: DatabaseService.instance.getServicesStream(
              category: _selectedCategory == 'All' ? null : _selectedCategory,
            ),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting && !snapshot.hasData) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24.0),
                    child: CircularProgressIndicator(color: AppColors.primaryOrange),
                  ),
                );
              }

              final allServices = snapshot.data ?? [];

              // Apply Active, Search Query & Price Filter
              var filtered = allServices.where((s) {
                if (!s.isActive) return false;
                final matchQuery = _searchQuery.isEmpty ||
                    s.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                    s.description.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                    s.category.toLowerCase().contains(_searchQuery.toLowerCase());
                final matchPrice = s.price <= _maxPriceFilter;
                return matchQuery && matchPrice;
              }).toList();

              // Apply Sorting
              if (_sortBy == 'Price: Low to High') {
                filtered.sort((a, b) => a.price.compareTo(b.price));
              } else if (_sortBy == 'Price: High to Low') {
                filtered.sort((a, b) => b.price.compareTo(a.price));
              } else if (_sortBy == 'Top Rated') {
                filtered.sort((a, b) => b.rating.compareTo(a.rating));
              }

              if (filtered.isEmpty) {
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Column(
                    children: [
                      const Icon(Icons.search_off, size: 48, color: Colors.grey),
                      const SizedBox(height: 10),
                      Text(
                        'No services match your filters',
                        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade700, fontSize: 13),
                      ),
                      const SizedBox(height: 6),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryOrange,
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: _resetFilters,
                        child: const Text('Reset Filters', style: TextStyle(color: Colors.white, fontSize: 11)),
                      ),
                    ],
                  ),
                );
              }

              // Show all matching active services so newly added Admin services appear immediately
              final displayList = filtered;

              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: displayList.length,
                itemBuilder: (context, index) {
                  return _buildHomeServiceCard(displayList[index]);
                },
              );
            },
          ),
          const SizedBox(height: 24),

          // 8. Section Header: Winter Special Offers
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Winter Special Offers',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Text(
                'Limited Period',
                style: TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // 9. Live Festival Offers Cards from Firestore (With 1-Tap Apply)
          StreamBuilder<List<OfferModel>>(
            stream: DatabaseService.instance.getOffersStream(),
            builder: (context, snapshot) {
              final activeOffers = (snapshot.data ?? [])
                  .where((o) => o.isActive)
                  .toList();
              if (activeOffers.isEmpty) {
                return Column(
                  children: _festivalOffers
                      .map((offer) => _buildFestivalOfferCard(offer))
                      .toList(),
                );
              }
              return Column(
                children: List.generate(activeOffers.length, (idx) {
                  final offer = activeOffers[idx];
                  final gradients = [
                    const [Color(0xFFEA580C), Color(0xFFF97316)],
                    const [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                    const [Color(0xFF0D9488), Color(0xFF14B8A6)],
                  ];
                  return _buildFestivalOfferCard({
                    'code': offer.couponCode,
                    'badge': 'ACTIVE',
                    'badgeColor': const Color(0xFF10B981),
                    'title': offer.title,
                    'discount':
                        'FLAT ${offer.discountPercentage.toStringAsFixed(0)}% OFF',
                    'subtitle': offer.description,
                    'validity': 'Valid until: ${offer.validUntil}',
                    'isActive': offer.isActive,
                    'discountPct': offer.discountPercentage,
                    'gradient': gradients[idx % gradients.length],
                  });
                }),
              );
            },
          ),
          const SizedBox(height: 20),

          // 10. Syllabus Unit-6: Live Car Care Tips via REST API (HTTP GET)
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Studio Car Care Tips',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Text(
                'Live REST API',
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.primaryOrange,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          FutureBuilder<List<Map<String, String>>>(
            future: _carCareTipsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting &&
                  !snapshot.hasData) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: CircularProgressIndicator(
                      color: AppColors.primaryOrange,
                    ),
                  ),
                );
              }
              final tips = snapshot.data ?? [];
              return Column(
                children: tips.take(3).map((tip) {
                  return Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF6EA),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.tips_and_updates_outlined,
                            color: AppColors.primaryOrange,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                tip['title'] ?? 'CAR CARE TIP',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                tip['body'] ?? '',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF64748B),
                                  height: 1.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  // Helper Widget: Home Screen Service Card
  Widget _buildHomeServiceCard(ServiceModel service) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ServiceDetailsScreen(service: service),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Dedicated Proper Service Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                children: [
                  Image.asset(
                    service.resolvedImage,
                    height: 135,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 135,
                      color: const Color(0xFF1E293B),
                      child: const Center(
                        child: Icon(
                          Icons.directions_car,
                          color: Colors.white54,
                          size: 40,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        service.category.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // Rating & Badge Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF6EA),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: AppColors.primaryOrange.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Text(
                    service.category.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryOrange,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 15),
                    const SizedBox(width: 4),
                    Text(
                      '${service.rating} (${service.reviewsCount})',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Service Title
            Text(
              service.name,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),

            // Description
            Text(
              service.description,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade600,
                letterSpacing: 0.2,
              ),
            ),
            const SizedBox(height: 12),

            // Price, Duration and Action Buttons
            Row(
              children: [
                // Price & Duration
                Expanded(
                  child: Row(
                    children: [
                      Text(
                        '₹${service.price.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryOrange,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '• ${service.durationMinutes >= 60 ? "${(service.durationMinutes / 60).round()} hrs" : "${service.durationMinutes} mins"}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF64748B),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                // Wishlist Icon Button
                GestureDetector(
                  onTap: () {
                    WishlistStore.instance.toggle(service);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          WishlistStore.instance.contains(service.id)
                              ? 'Added to Wishlist'
                              : 'Removed from Wishlist',
                        ),
                        duration: const Duration(seconds: 1),
                        backgroundColor: AppColors.primaryOrange,
                      ),
                    );
                    setState(() {});
                  },
                  child: Container(
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.primaryOrange),
                    ),
                    child: Icon(
                      WishlistStore.instance.contains(service.id)
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: AppColors.primaryOrange,
                      size: 16,
                    ),
                  ),
                ),
                const SizedBox(width: 8),

                // + Add Button
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CartScreen(addedService: service),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                    decoration: BoxDecoration(
                      color: AppColors.primaryOrange,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      '+ Add',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper Widget: Festival Offer Card
  Widget _buildFestivalOfferCard(Map<String, dynamic> offer) {
    final bool isActive = offer['isActive'] as bool;
    final List<Color> gradientColors = offer['gradient'] as List<Color>;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: gradientColors.first.withValues(alpha: 0.25),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row: Coupon Code & Status Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  offer['code'] as String,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.0,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 3,
                      backgroundColor: offer['badgeColor'] as Color,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      offer['badge'] as String,
                      style: TextStyle(
                        color: offer['badgeColor'] as Color,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Title & Discount
          Text(
            offer['title'] as String,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            offer['discount'] as String,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            offer['subtitle'] as String,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 12),

          // Validity & Action Button Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.calendar_today, color: Colors.white70, size: 12),
                  const SizedBox(width: 4),
                  Text(
                    offer['validity'] as String,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              // Action Button
              if (isActive)
                ElevatedButton(
                  onPressed: () {
                    final code = offer['code'] as String;
                    final pct = offer['discountPct'] as double?;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Coupon $code applied! Opening cart...',
                        ),
                        backgroundColor: const Color(0xFF10B981),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CartScreen(
                          appliedOfferCode: code,
                          appliedDiscountPercentage: pct,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: gradientColors.first,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    elevation: 0,
                  ),
                  child: const Text(
                    'APPLY OFFER',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
