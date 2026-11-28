import 'package:flutter/material.dart';

import '../models/service_model.dart';
import '../models/wishlist_store.dart';
import '../resources/app_colors.dart';
import 'cart_screen.dart';

/// Syllabus Topic: CE935 Unit-4 (Sliver Widgets: CustomScrollView, SliverAppBar;
/// Single Child: AspectRatio, Baseline, ConstrainedBox, Transform;
/// Unit-3: ExpansionTile / Expansion Panel, FloatingActionButton)
class ServiceDetailsScreen extends StatefulWidget {
  final ServiceModel service;

  const ServiceDetailsScreen({super.key, required this.service});

  @override
  State<ServiceDetailsScreen> createState() => _ServiceDetailsScreenState();
}

class _ServiceDetailsScreenState extends State<ServiceDetailsScreen> {
  bool get isFavorite => WishlistStore.instance.contains(widget.service.id);
  bool _isIncludedExpanded = true;
  bool _isWarrantyExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      // Syllabus Unit-3: FloatingActionButton
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Support line: Call +91 98765 43210 for ${widget.service.name} inquiry'),
              backgroundColor: AppColors.primaryOrange,
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
        backgroundColor: AppColors.primaryOrange,
        icon: const Icon(Icons.headset_mic_outlined, color: Colors.white, size: 20),
        label: const Text(
          'Quick Help',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
        ),
      ),

      // Syllabus Unit-4: Sliver Widgets (CustomScrollView + SliverAppBar)
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260.0,
            pinned: true,
            elevation: 1,
            backgroundColor: const Color(0xFF1E293B),
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: Colors.black45,
                child: IconButton(
                  icon: const Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.white,
                    size: 16,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: CircleAvatar(
                  backgroundColor: Colors.black45,
                  child: IconButton(
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite ? Colors.redAccent : Colors.white,
                      size: 20,
                    ),
                    onPressed: () {
                      setState(() {
                        WishlistStore.instance.toggle(widget.service);
                      });
                    },
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                widget.service.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(color: Colors.black87, blurRadius: 6),
                  ],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Syllabus Unit-4: AspectRatio (Single Child Layout)
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Image.asset(
                      widget.service.resolvedImage,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: const Color(0xFF1E293B),
                          child: const Center(
                            child: Icon(
                              Icons.directions_car_filled,
                              color: Colors.white54,
                              size: 48,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // Bottom Gradient
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    height: 100,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.8),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ),

                  // Category Badge Floating on Top-Left with Syllabus Unit-4: Transform
                  Positioned(
                    top: 80,
                    left: 16,
                    child: Transform.rotate(
                      angle: -0.04, // slight stylish slant
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primaryOrange,
                          borderRadius: BorderRadius.circular(6),
                          boxShadow: const [
                            BoxShadow(color: Colors.black38, blurRadius: 4),
                          ],
                        ),
                        child: Text(
                          widget.service.category.toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Content body
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Service Title
                  Text(
                    widget.service.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Syllabus Unit-4: Baseline (Single Child Layout)
                  // Baseline aligns the currency symbol ₹ with the price text baseline
                  Row(
                    children: [
                      Baseline(
                        baseline: 26.0,
                        baselineType: TextBaseline.alphabetic,
                        child: const Text(
                          '₹',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryOrange,
                          ),
                        ),
                      ),
                      Baseline(
                        baseline: 26.0,
                        baselineType: TextBaseline.alphabetic,
                        child: Text(
                          widget.service.price.toStringAsFixed(0),
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryOrange,
                          ),
                        ),
                      ),
                      if (widget.service.warrantyPeriod.isNotEmpty) ...[
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE6F4EA),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: const Color(0xFF10B981), width: 0.8),
                          ),
                          child: Text(
                            '${widget.service.warrantyPeriod} WARRANTY',
                            style: const TextStyle(
                              color: Color(0xFF10B981),
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Rating & Duration Row
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 18),
                      const SizedBox(width: 4),
                      Text(
                        widget.service.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Icon(Icons.access_time, color: Colors.grey, size: 18),
                      const SizedBox(width: 4),
                      Text(
                        _formatDuration(widget.service.durationMinutes),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Divider(color: Color(0xFFE2E8F0)),
                  const SizedBox(height: 12),

                  // Overview Section
                  const Text(
                    'Service Overview',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.service.description,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF64748B),
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Syllabus Topic: CE935 Unit-4 (Multi-child Layout: Flow & FlowDelegate)
                  SizedBox(
                    height: 34,
                    child: Flow(
                      delegate: _StudioFeatureFlowDelegate(),
                      children: [
                        _buildFlowChip(Icons.verified, '100% Genuine'),
                        _buildFlowChip(Icons.star, 'Studio Pro'),
                        _buildFlowChip(Icons.speed, 'Express Care'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Syllabus Unit-3: ExpansionPanelList & ExpansionPanel
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: ExpansionPanelList(
                      elevation: 0,
                      expandedHeaderPadding: EdgeInsets.zero,
                      dividerColor: const Color(0xFFE2E8F0),
                      expansionCallback: (panelIndex, isExpanded) {
                        setState(() {
                          if (panelIndex == 0) {
                            _isIncludedExpanded = isExpanded;
                          } else if (panelIndex == 1) {
                            _isWarrantyExpanded = isExpanded;
                          }
                        });
                      },
                      children: [
                        ExpansionPanel(
                          backgroundColor: Colors.white,
                          canTapOnHeader: true,
                          isExpanded: _isIncludedExpanded,
                          headerBuilder: (context, isExpanded) {
                            return const ListTile(
                              leading: Icon(
                                Icons.checklist,
                                color: AppColors.primaryOrange,
                              ),
                              title: Text(
                                "What's Included in this Service",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            );
                          },
                          body: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: widget.service.whatsIncluded.isNotEmpty
                                  ? widget.service.whatsIncluded
                                      .map(_buildIncludedItem)
                                      .toList()
                                  : [
                                      const Text(
                                        'Standard studio detailing & certified inspection included.',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                            ),
                          ),
                        ),
                        ExpansionPanel(
                          backgroundColor: Colors.white,
                          canTapOnHeader: true,
                          isExpanded: _isWarrantyExpanded,
                          headerBuilder: (context, isExpanded) {
                            return const ListTile(
                              leading: Icon(
                                Icons.verified_outlined,
                                color: Color(0xFF10B981),
                              ),
                              title: Text(
                                'Warranty & Quality Assurance',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            );
                          },
                          body: const Padding(
                            padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
                            child: Text(
                              '• 100% Genuine imported ceramic and TPU PPF products.\n'
                              '• Anti-peeling and anti-yellowing lab test certification.\n'
                              '• Free follow-up inspection at Creation Car Care Studio within 30 days.',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF64748B),
                                height: 1.4,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),

      // Bottom Add to Cart Bar with Syllabus Unit-4: ConstrainedBox
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total Price',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '₹${widget.service.price.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              const Spacer(),

              // Syllabus Unit-4: ConstrainedBox (Single Child Layout)
              ConstrainedBox(
                constraints: const BoxConstraints(
                  minWidth: 160,
                  maxWidth: 220,
                  minHeight: 46,
                ),
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CartScreen(addedService: widget.service),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.shopping_cart_outlined,
                    size: 18,
                    color: Colors.white,
                  ),
                  label: const Text(
                    'ADD TO CART',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryOrange,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDuration(int minutes) {
    if (minutes >= 24 * 60 && minutes % (24 * 60) == 0) {
      return '${minutes ~/ (24 * 60)} Days';
    }
    if (minutes >= 60 && minutes % 60 == 0) {
      return '${minutes ~/ 60} Hours';
    }
    return '$minutes mins';
  }

  Widget _buildIncludedItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Icon(Icons.check_circle, color: Color(0xFF10B981), size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Flow Feature Chip
  Widget _buildFlowChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7ED),
        border: Border.all(color: const Color(0xFFFFEDD5)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.primaryOrange),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primaryOrange),
          ),
        ],
      ),
    );
  }
}

/// Syllabus Topic: CE935 Unit-4 FlowDelegate
class _StudioFeatureFlowDelegate extends FlowDelegate {
  @override
  void paintChildren(FlowPaintingContext context) {
    double dx = 0.0;
    for (int i = 0; i < context.childCount; i++) {
      context.paintChild(
        i,
        transform: Matrix4.translationValues(dx, 0.0, 0.0),
      );
      dx += 114.0;
    }
  }

  @override
  bool shouldRepaint(_StudioFeatureFlowDelegate oldDelegate) => false;
}
