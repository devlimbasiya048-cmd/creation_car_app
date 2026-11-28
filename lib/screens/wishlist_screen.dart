import 'package:flutter/material.dart';

import '../controls/app_bottom_nav.dart';
import '../models/service_model.dart';
import '../models/wishlist_store.dart';
import '../resources/app_colors.dart';
import 'cart_screen.dart';
import 'service_details_screen.dart';

/// Syllabus Topic: CE935 Unit-5 (Animation: AnimatedList & AnimatedBuilder)
class WishlistScreen extends StatefulWidget {
  final bool isTab;

  const WishlistScreen({super.key, this.isTab = false});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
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
          'My Wishlist',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      // Syllabus Unit-5: AnimatedBuilder
      body: AnimatedBuilder(
        animation: WishlistStore.instance,
        builder: (context, _) {
          final services = WishlistStore.instance.services;
          if (services.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 54, color: Colors.grey),
                  SizedBox(height: 12),
                  Text(
                    'Your wishlist is empty',
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            );
          }

          // Syllabus Unit-5: AnimatedList
          return AnimatedList(
            key: _listKey,
            padding: const EdgeInsets.all(16),
            initialItemCount: services.length,
            itemBuilder: (context, index, animation) {
              if (index >= services.length) return const SizedBox.shrink();
              final service = services[index];
              return SizeTransition(
                sizeFactor: animation,
                child: _buildWishlistServiceCard(context, service, index),
              );
            },
          );
        },
      ),
      bottomNavigationBar: widget.isTab ? null : const AppBottomNav(selectedIndex: 3),
    );
  }

  Widget _buildWishlistServiceCard(
    BuildContext context,
    ServiceModel service,
    int index,
  ) {
    final duration = service.durationMinutes >= 24 * 60 &&
            service.durationMinutes % (24 * 60) == 0
        ? '${service.durationMinutes ~/ (24 * 60)} Days'
        : service.durationMinutes >= 60 && service.durationMinutes % 60 == 0
            ? '${service.durationMinutes ~/ 60} Hours'
            : '${service.durationMinutes} mins';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: Colors.white,
      elevation: 0.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ServiceDetailsScreen(service: service),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                service.name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 14),
                  const SizedBox(width: 4),
                  Text(
                    service.rating.toStringAsFixed(1),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '₹${service.price.toStringAsFixed(0)} • $duration',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryOrange,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                service.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF64748B),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    tooltip: 'Remove from wishlist',
                    onPressed: () {
                      _listKey.currentState?.removeItem(
                        index,
                        (context, animation) => SizeTransition(
                          sizeFactor: animation,
                          child: const SizedBox.shrink(),
                        ),
                        duration: const Duration(milliseconds: 250),
                      );
                      WishlistStore.instance.remove(service.id);
                    },
                    icon: const Icon(
                      Icons.favorite,
                      color: AppColors.primaryOrange,
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryOrange,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CartScreen(addedService: service),
                        ),
                      );
                    },
                    child: const Text('Add to Cart', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
