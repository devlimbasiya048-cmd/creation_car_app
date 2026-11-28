import 'package:flutter/material.dart';

import '../models/service_model.dart';
import '../resources/app_colors.dart';
import '../services/database_service.dart';
import 'add_service.dart';

/// Figma Image 2 Screen 5 & 6: Manage Services with 4 Categories & Live Firestore CRUD
class ManageServicesScreen extends StatefulWidget {
  final bool isTab;

  const ManageServicesScreen({super.key, this.isTab = false});

  @override
  State<ManageServicesScreen> createState() => _ManageServicesScreenState();
}

class _ManageServicesScreenState extends State<ManageServicesScreen> {
  // 0: Correction, 1: Protection (PPF), 2: Ceramic Coating, 3: Washing & Spa
  int _selectedCategory = 0;

  static const List<String> _categories = [
    'Correction',
    'Protection (PPF)',
    'Ceramic Coating',
    'Washing & Spa',
  ];

  void _openAddService() async {
    await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(builder: (_) => const AddServiceScreen()),
    );
  }

  void _openEditServiceDialog(ServiceModel service) {
    final titleController = TextEditingController(text: service.name);
    final descController = TextEditingController(text: service.description);
    final priceController =
        TextEditingController(text: service.price.toStringAsFixed(0));
    final durationController =
        TextEditingController(text: '${service.durationMinutes} min');

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Row(
            children: [
              Icon(Icons.edit, color: AppColors.primaryOrange, size: 20),
              SizedBox(width: 8),
              Text(
                'Edit Service Details',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    labelText: 'Service Name',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descController,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Description',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: priceController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Price (₹)',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: durationController,
                        decoration: const InputDecoration(
                          labelText: 'Duration',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text(
                'CANCEL',
                style: TextStyle(color: Colors.grey),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                if (titleController.text.trim().isEmpty) return;
                final priceVal = double.tryParse(priceController.text
                        .trim()
                        .replaceAll(RegExp(r'[^0-9.]'), '')) ??
                    service.price;
                final durationVal = int.tryParse(RegExp(r'\d+')
                            .firstMatch(durationController.text.trim())
                            ?.group(0) ??
                        '') ??
                    service.durationMinutes;

                final updated = ServiceModel(
                  id: service.id,
                  name: titleController.text.trim(),
                  category: service.category,
                  price: priceVal,
                  durationMinutes: durationVal,
                  rating: service.rating,
                  reviewsCount: service.reviewsCount,
                  description: descController.text.trim(),
                  whatsIncluded: service.whatsIncluded.isNotEmpty
                      ? service.whatsIncluded
                      : const [
                          'Studio Quality Detailing',
                          'Warranty Included',
                        ],
                  isActive: service.isActive,
                  isWishlisted: service.isWishlisted,
                  warrantyPeriod: service.warrantyPeriod,
                  imagePath: service.resolvedImage,
                );

                try {
                  await DatabaseService.instance.updateService(updated);
                  if (!mounted || !ctx.mounted) return;
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Service "${updated.name}" updated in Firestore!',
                      ),
                      backgroundColor: const Color(0xFF10B981),
                    ),
                  );
                } catch (e) {
                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Firebase Error: $e'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryOrange,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'UPDATE',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  String _formatDuration(int mins) {
    if (mins >= 1440) {
      final days = (mins / 1440).round();
      return '$days ${days == 1 ? 'Day' : 'Days'}';
    }
    if (mins >= 60 && mins % 60 == 0) {
      final hrs = mins ~/ 60;
      return '$hrs ${hrs == 1 ? 'Hour' : 'Hours'}';
    }
    return '$mins min';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        automaticallyImplyLeading: !widget.isTab,
        title: const Text(
          'Manage Services',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: StreamBuilder<List<ServiceModel>>(
        stream: DatabaseService.instance.getServicesStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              !snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primaryOrange),
            );
          }

          final allServices = snapshot.data ?? [];
          final selectedCatName = _categories[_selectedCategory];
          final currentList = allServices
              .where(
                (s) => s.category.toLowerCase() == selectedCatName.toLowerCase(),
              )
              .toList();

          int countForCategory(String cat) => allServices
              .where((s) => s.category.toLowerCase() == cat.toLowerCase())
              .length;

          return Column(
            children: [
              // 1. Add Service Button + Category Filter Tabs
              Container(
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: ElevatedButton.icon(
                        onPressed: _openAddService,
                        icon: const Icon(Icons.add, color: Colors.white, size: 18),
                        label: const Text(
                          'ADD NEW SERVICE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0F172A),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 0,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(_categories.length, (idx) {
                          final cat = _categories[idx];
                          return Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: _buildCategoryTab(
                              title: '$cat (${countForCategory(cat)})',
                              index: idx,
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: Color(0xFFE2E8F0)),

              // 3. Services List with Toggles & Edit/Delete
              Expanded(
                child: currentList.isEmpty
                    ? Center(
                        child: Text(
                          'No services in $selectedCatName yet.',
                          style: const TextStyle(color: Colors.grey),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: currentList.length,
                        itemBuilder: (context, index) {
                          final service = currentList[index];
                          final isActive = service.isActive;

                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border:
                                  Border.all(color: const Color(0xFFE2E8F0)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.02),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: Image.asset(
                                        service.resolvedImage,
                                        width: 50,
                                        height: 50,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) =>
                                                Container(
                                          width: 50,
                                          height: 50,
                                          color: const Color(0xFFE0F2FE),
                                          child: const Icon(
                                            Icons.auto_awesome_outlined,
                                            color: AppColors.primaryOrange,
                                            size: 22,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            service.name,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              color: isActive
                                                  ? Colors.black87
                                                  : Colors.grey,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            service.description,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 10,
                                              color: Colors.grey,
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Row(
                                            children: [
                                              Text(
                                                '₹${service.price.toStringAsFixed(0)}',
                                                style: TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.bold,
                                                  color: isActive
                                                      ? AppColors.primaryOrange
                                                      : Colors.grey,
                                                ),
                                              ),
                                              const SizedBox(width: 6),
                                              Text(
                                                '• ${_formatDuration(service.durationMinutes)}',
                                                style: const TextStyle(
                                                  fontSize: 10,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        SizedBox(
                                          height: 28,
                                          child: Transform.scale(
                                            scale: 0.75,
                                            child: Switch(
                                              value: isActive,
                                              activeThumbColor:
                                                  const Color(0xFF10B981),
                                              onChanged: (val) async {
                                                try {
                                                  await DatabaseService.instance
                                                      .toggleServiceStatus(
                                                          service.id, val);
                                                  if (!context.mounted) return;
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                        '${service.name} is now ${val ? "Active" : "Disabled"} in Firestore',
                                                      ),
                                                      duration: const Duration(
                                                          seconds: 1),
                                                    ),
                                                  );
                                                } catch (e) {
                                                  if (!context.mounted) return;
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                          'Firebase Error: $e'),
                                                      backgroundColor:
                                                          Colors.red,
                                                    ),
                                                  );
                                                }
                                              },
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          isActive ? 'ACTIVE' : 'OFF',
                                          style: TextStyle(
                                            fontSize: 9,
                                            fontWeight: FontWeight.bold,
                                            color: isActive
                                                ? const Color(0xFF10B981)
                                                : Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const Padding(
                                  padding: EdgeInsets.only(top: 8, bottom: 4),
                                  child: Divider(
                                    height: 1,
                                    color: Color(0xFFF1F5F9),
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    InkWell(
                                      onTap: () =>
                                          _openEditServiceDialog(service),
                                      borderRadius: BorderRadius.circular(6),
                                      child: const Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              Icons.edit_outlined,
                                              color: AppColors.primaryOrange,
                                              size: 15,
                                            ),
                                            SizedBox(width: 4),
                                            Text(
                                              'Edit',
                                              style: TextStyle(
                                                color: AppColors.primaryOrange,
                                                fontSize: 11,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    InkWell(
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (ctx) => AlertDialog(
                                            title: const Text('Delete Service?'),
                                            content: Text(
                                              'Are you sure you want to delete "${service.name}"?',
                                            ),
                                            actions: [
                                              TextButton(
                                                onPressed: () =>
                                                    Navigator.pop(ctx),
                                                child: const Text('CANCEL'),
                                              ),
                                              TextButton(
                                                onPressed: () async {
                                                  final messenger =
                                                      ScaffoldMessenger.of(
                                                          context);
                                                  Navigator.pop(ctx);
                                                  try {
                                                    await DatabaseService
                                                        .instance
                                                        .deleteService(
                                                            service.id);
                                                    messenger.showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          'Service "${service.name}" deleted from Firestore',
                                                        ),
                                                      ),
                                                    );
                                                  } catch (e) {
                                                    messenger.showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                            'Firebase Error: $e'),
                                                        backgroundColor:
                                                            Colors.red,
                                                      ),
                                                    );
                                                  }
                                                },
                                                child: const Text(
                                                  'DELETE',
                                                  style: TextStyle(
                                                    color: Colors.red,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                      borderRadius: BorderRadius.circular(6),
                                      child: const Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              Icons.delete_outline,
                                              color: Colors.redAccent,
                                              size: 15,
                                            ),
                                            SizedBox(width: 4),
                                            Text(
                                              'Delete',
                                              style: TextStyle(
                                                color: Colors.redAccent,
                                                fontSize: 11,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCategoryTab({required String title, required int index}) {
    final isSelected = _selectedCategory == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCategory = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryOrange : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color:
                isSelected ? AppColors.primaryOrange : const Color(0xFFE2E8F0),
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.white : const Color(0xFF64748B),
          ),
        ),
      ),
    );
  }
}
