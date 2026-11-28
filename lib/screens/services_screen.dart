import 'package:flutter/material.dart';

import '../controls/app_bottom_nav.dart';
import '../models/service_model.dart';
import '../models/wishlist_store.dart';
import '../resources/app_colors.dart';
import '../services/database_service.dart';
import 'cart_screen.dart';
import 'service_details_screen.dart';
import 'wishlist_screen.dart';

/// Syllabus Topic: CE935 Unit-4 (Custom Layouts, Category Filtering, ListView)
/// Services Screen with 4 distinct categories: Correction, Protection (PPF), Ceramic Coating, Washing & Spa
class ServicesScreen extends StatefulWidget {
  final bool isTab;
  final int initialCategoryIndex;

  const ServicesScreen({
    super.key,
    this.isTab = false,
    this.initialCategoryIndex = 0,
  });

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  late int selectedCategoryIndex;
  double _maxPriceFilter = 50000.0;
  bool _showPriceFilter = false;

  final List<String> categories = const [
    'Correction',
    'Protection (PPF)',
    'Ceramic Coating',
    'Washing & Spa',
  ];

  // 1. Correction Services
  final List<Map<String, dynamic>> correctionServices = const [
    {
      'title': 'Car aroma therapy - Basic',
      'image': 'assets/services/aroma_therapy.jpg',
      'rating': '4.0',
      'reviewsCount': 45,
      'price': '₹599',
      'duration': '60 mins',
      'description': 'PROTECTS FROM BACTERIA & CLEANS SEATS',
      'whatsIncluded': [
        'Complete vacuum cleaning of interior',
        'Aroma therapy steam sanitization',
        'Dashboard & door trim polish',
      ],
      'warrantyPeriod': '1 Month',
    },
    {
      'title': 'Salt water stain removal treatment',
      'image': 'assets/services/stain_removal.jpg',
      'rating': '4.0',
      'reviewsCount': 32,
      'price': '₹2,700',
      'duration': '90 mins',
      'description': 'REMOVES HARD WATER STAINS FROM BODY & GLASS',
      'whatsIncluded': [
        'Acid-free mineral stain dissolution',
        'Glass rubbing compound',
        'Protective sealant layer',
      ],
      'warrantyPeriod': '3 Months',
    },
    {
      'title': 'Windshield Scratch Remover',
      'image': 'assets/services/windshield_scratch.jpg',
      'rating': '4.2',
      'reviewsCount': 28,
      'price': '₹3,800',
      'duration': '150 mins',
      'description': 'RESTORES CLARITY & REMOVES DEEP SCRATCHES',
      'whatsIncluded': [
        'Cerium oxide glass polishing',
        'Wiper blade mark removal',
        'Hydrophobic rain treatment',
      ],
      'warrantyPeriod': '6 Months',
    },
  ];

  // 2. Protection (PPF) Services
  final List<Map<String, dynamic>> protectionServices = const [
    {
      'title': 'Full Body PPF Protection',
      'image': 'assets/services/full_ppf.jpg',
      'rating': '4.9',
      'reviewsCount': 120,
      'price': '₹45,000',
      'duration': '2 Days',
      'description': 'SELF-HEALING TPU FILM. ULTIMATE PROTECTION',
      'whatsIncluded': [
        'Ultra-gloss TPU film installation',
        'Self-healing scratch resistance against rocks & gravel',
        '5 Years manufacturer warranty',
        'Edge wrapping technique',
      ],
      'warrantyPeriod': '5 Years Warranty',
    },
    {
      'title': 'Front Bumper PPF Guard',
      'image': 'assets/services/bumper_ppf.jpg',
      'rating': '4.8',
      'reviewsCount': 64,
      'price': '₹8,500',
      'duration': '4 Hours',
      'description': 'HIGH IMPACT PROTECTION FOR FRONT BUMPER',
      'whatsIncluded': [
        'Computerized pre-cut film fitment',
        'Protection from road debris & stone chips',
        'Glossy clear coat finish',
      ],
      'warrantyPeriod': '3 Years Warranty',
    },
    {
      'title': 'Headlight & Taillight PPF',
      'image': 'assets/services/headlight_ppf.jpg',
      'rating': '4.7',
      'reviewsCount': 42,
      'price': '₹3,500',
      'duration': '2 Hours',
      'description': 'PREVENTS YELLOWING & SCRATCHES ON LIGHTS',
      'whatsIncluded': [
        'UV inhibitor PPF layer',
        'Protection from stone chips',
        'High optical clarity transparent film',
      ],
      'warrantyPeriod': '3 Years Warranty',
    },
  ];

  // 3. Ceramic Coating Services
  final List<Map<String, dynamic>> ceramicServices = const [
    {
      'title': '9H Nano Ceramic Coating',
      'image': 'assets/services/nano_ceramic.jpg',
      'rating': '4.9',
      'reviewsCount': 88,
      'price': '₹14,999',
      'duration': '6 Hours',
      'description': 'HIGH GLOSS MIRROR FINISH & 9H HARDNESS SHIELD',
      'whatsIncluded': [
        'Paint de-contamination & clay bar',
        '2-stage paint correction polish',
        '2 layers of 9H nano ceramic coat',
        'Hydrophobic water-beading effect',
      ],
      'warrantyPeriod': '3 Years Warranty',
    },
    {
      'title': 'Ceramic Top Coat Shield',
      'image': 'assets/services/water_beading.jpg',
      'rating': '4.8',
      'reviewsCount': 51,
      'price': '₹5,999',
      'duration': '3 Hours',
      'description': 'HYDROPHOBIC WATER-REPELLENT TOP COAT',
      'whatsIncluded': [
        'Single stage gloss polish',
        'Hydrophobic SiO2 ceramic spray',
        'Prevents bird droppings & swirl marks',
      ],
      'warrantyPeriod': '1 Year Warranty',
    },
    {
      'title': 'Windshield & Glass Ceramic Coat',
      'image': 'assets/services/glass_coating.jpg',
      'rating': '4.6',
      'reviewsCount': 39,
      'price': '₹2,499',
      'duration': '2 Hours',
      'description': 'RAIN REPELLENT & CRYSTAL CLEAR VISION COATING',
      'whatsIncluded': [
        'Chemical glass decontamination',
        'Fluoropolymer rain-repellent coat',
        'Improves night driving visibility',
      ],
      'warrantyPeriod': '1 Year Warranty',
    },
  ];

  // 4. Washing & Spa Services
  final List<Map<String, dynamic>> washingServices = const [
    {
      'title': 'Express Foam Wash & Vacuum',
      'image': 'assets/services/foam_wash.jpg',
      'rating': '4.5',
      'reviewsCount': 95,
      'price': '₹499',
      'duration': '45 mins',
      'description': 'COMPLETE EXTERIOR FOAM WASH + INTERIOR VACUUM',
      'whatsIncluded': [
        'High pressure pH-neutral snow foam wash',
        'Interior vacuuming of seats & foot mats',
        'Tire dressing & microfiber dry',
      ],
      'warrantyPeriod': 'N/A',
    },
    {
      'title': 'Deep Interior Sanitization & Spa',
      'image': 'assets/services/interior_spa.jpg',
      'rating': '4.8',
      'reviewsCount': 73,
      'price': '₹1,899',
      'duration': '90 mins',
      'description': 'STEAM EXTRACTION CLEANING OF UPHOLSTERY & AC',
      'whatsIncluded': [
        'Steam cleaning of seats & fabric',
        'AC duct anti-bacterial disinfectant',
        'Roof liner & boot deep cleaning',
      ],
      'warrantyPeriod': '1 Month',
    },
    {
      'title': 'Underbody Anti-Rust Wash',
      'image': 'assets/services/underbody_wash.jpg',
      'rating': '4.4',
      'reviewsCount': 36,
      'price': '₹899',
      'duration': '60 mins',
      'description': 'CHASSIS PRESSURE WASH & ANTI-CORROSION SHIELD',
      'whatsIncluded': [
        'Under-chassis mud removal pressure spray',
        'Silencer coating inspection',
        'Anti-corrosion protective film spray',
      ],
      'warrantyPeriod': '3 Months',
    },
  ];

  @override
  void initState() {
    super.initState();
    selectedCategoryIndex = widget.initialCategoryIndex;
  }

  // Returns service list corresponding to active category tab
  List<Map<String, dynamic>> get currentServices {
    switch (selectedCategoryIndex) {
      case 0:
        return correctionServices;
      case 1:
        return protectionServices;
      case 2:
        return ceramicServices;
      case 3:
        return washingServices;
      default:
        return correctionServices;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        centerTitle: true,
        automaticallyImplyLeading: !widget.isTab,
        leading: widget.isTab
            ? null
            : IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.black,
                  size: 18,
                ),
                onPressed: () => Navigator.pop(context),
              ),
        title: const Text(
          'Our Services',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          // 4 Category Tabs (Horizontal Scrollable to prevent mobile overflow)
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: List.generate(categories.length, (index) {
                  return Padding(
                    padding: EdgeInsets.only(
                      right: index == categories.length - 1 ? 0 : 8.0,
                    ),
                    child: _buildCategoryTab(categories[index], index),
                  );
                }),
              ),
            ),
          ),

          // Syllabus Topic: CE935 Unit-3 (Input: Slider) - Price Filter Slider
          if (_showPriceFilter)
            Container(
              decoration: const BoxDecoration(
                color: Color(0xFFFFF7ED),
                border: Border(bottom: BorderSide(color: Color(0xFFFFEDD5))),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  // Syllabus Unit-5: AnimatedAlign (Filter Mode Switcher)
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _maxPriceFilter = _maxPriceFilter < 50000 ? 50000.0 : 15000.0;
                      });
                    },
                    child: Container(
                      height: 28,
                      width: 72,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFE0B2),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: AnimatedAlign(
                        alignment: _maxPriceFilter < 50000 ? Alignment.centerRight : Alignment.centerLeft,
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        child: Container(
                          width: 36,
                          height: 24,
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          decoration: BoxDecoration(
                            color: AppColors.primaryOrange,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text(
                              _maxPriceFilter < 50000 ? 'Cap' : 'Max',
                              style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '₹${_maxPriceFilter.toInt()}',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryOrange),
                  ),
                  Expanded(
                    child: Slider(
                      value: _maxPriceFilter,
                      min: 500,
                      max: 50000,
                      divisions: 99,
                      activeColor: AppColors.primaryOrange,
                      inactiveColor: const Color(0xFFFFCC80),
                      label: 'Max: ₹${_maxPriceFilter.toInt()}',
                      onChanged: (val) {
                        setState(() {
                          _maxPriceFilter = val;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),

          // Active Category Services Cards List (Syllabus Unit-6: Data Retrieval via StreamBuilder from Firestore)
          Expanded(
            child: StreamBuilder<List<ServiceModel>>(
              stream: DatabaseService.instance.getServicesStream(
                category: categories[selectedCategoryIndex],
              ),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting && !snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primaryOrange),
                  );
                }

                final rawServices = snapshot.data ?? [];
                // Apply Active & Slider Filter
                final services = rawServices
                    .where((s) => s.isActive && s.price <= _maxPriceFilter)
                    .toList();

                if (services.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.car_repair, size: 48, color: Colors.grey.shade400),
                        const SizedBox(height: 12),
                        Text(
                          'No services found within ₹${_maxPriceFilter.toInt()} in ${categories[selectedCategoryIndex]}',
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16.0),
                  itemCount: services.length,
                  itemBuilder: (context, index) {
                    return _buildServiceCard(services[index]);
                  },
                );
              },
            ),
          ),
        ],
      ),

      // Syllabus Topic: CE935 Unit-3 (Button: Floating Action Button)
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          setState(() {
            _showPriceFilter = !_showPriceFilter;
          });
        },
        backgroundColor: AppColors.primaryOrange,
        icon: Icon(_showPriceFilter ? Icons.close : Icons.tune, color: Colors.white, size: 20),
        label: Text(
          _showPriceFilter ? 'Close Filter' : 'Price Filter (Slider)',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar:
          widget.isTab ? null : const AppBottomNav(selectedIndex: 1),
    );
  }

  // Category Selector Tab Button
  Widget _buildCategoryTab(String title, int index) {
    final isSelected = selectedCategoryIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategoryIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color:
              isSelected ? const Color(0xFFFFF6EA) : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color:
                isSelected ? AppColors.primaryOrange : const Color(0xFFE2E8F0),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color:
                  isSelected ? AppColors.primaryOrange : Colors.grey.shade700,
            ),
          ),
        ),
      ),
    );
  }

  // Helper Widget: Service Card (Card tap -> details, Heart -> Wishlist, +Add -> Cart)
  Widget _buildServiceCard(ServiceModel serviceModel) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ServiceDetailsScreen(service: serviceModel),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16.0),
        padding: const EdgeInsets.all(14.0),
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
                    serviceModel.resolvedImage,
                    height: 145,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 145,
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
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        serviceModel.category,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Service Title
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    serviceModel.name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),

            // Rating Row
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 16),
                const SizedBox(width: 4),
                Text(
                  '${serviceModel.rating.toStringAsFixed(1)} (${serviceModel.reviewsCount})',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),

            // Price & Duration Row
            Row(
              children: [
                Text(
                  '₹${serviceModel.price.toInt()}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryOrange,
                  ),
                ),
                Text(
                  serviceModel.durationMinutes >= 60
                      ? ' - ${(serviceModel.durationMinutes / 60).toStringAsFixed(serviceModel.durationMinutes % 60 == 0 ? 0 : 1)} hrs'
                      : ' - ${serviceModel.durationMinutes} mins',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),

            // Service Description
            Text(
              serviceModel.description,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade600,
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: 12),

            // Action Buttons (Heart Wishlist Redirect & + Add Cart Redirect)
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Heart Wishlist Button
                GestureDetector(
                  onTap: () {
                    WishlistStore.instance.add(serviceModel);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '${serviceModel.name} added to Wishlist!',
                        ),
                        backgroundColor: AppColors.primaryOrange,
                        duration: const Duration(seconds: 2),
                      ),
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const WishlistScreen(),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.primaryOrange),
                    ),
                    child: Icon(
                      WishlistStore.instance.contains(serviceModel.id)
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: AppColors.primaryOrange,
                      size: 18,
                    ),
                  ),
                ),
                const SizedBox(width: 10),

                // + Add Service Button
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CartScreen(
                          addedService: serviceModel,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.primaryOrange,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      '+ Add',
                      style: TextStyle(
                        fontSize: 13,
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
}