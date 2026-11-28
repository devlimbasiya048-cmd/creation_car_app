import 'package:flutter/material.dart';

import '../models/category_model.dart';
import '../resources/app_colors.dart';
import '../services/database_service.dart';

/// Figma Image 4 Screen 4: Category Management with Live Firestore CRUD
class CategoryManagementScreen extends StatefulWidget {
  const CategoryManagementScreen({super.key});

  @override
  State<CategoryManagementScreen> createState() =>
      _CategoryManagementScreenState();
}

class _CategoryManagementScreenState extends State<CategoryManagementScreen> {
  IconData _iconForCategory(String name) {
    final lower = name.toLowerCase();
    if (lower.contains('correction')) return Icons.auto_fix_high_outlined;
    if (lower.contains('ppf') || lower.contains('protection')) {
      return Icons.verified_user_outlined;
    }
    if (lower.contains('ceramic')) return Icons.shield_outlined;
    if (lower.contains('wash') || lower.contains('spa')) {
      return Icons.local_car_wash_outlined;
    }
    return Icons.auto_awesome;
  }

  Color _bgForCategory(String name) {
    final lower = name.toLowerCase();
    if (lower.contains('correction')) return const Color(0xFFE0F2FE);
    if (lower.contains('ppf') || lower.contains('protection')) {
      return const Color(0xFFEDE9FE);
    }
    if (lower.contains('ceramic')) return const Color(0xFFFFEDD5);
    if (lower.contains('wash') || lower.contains('spa')) {
      return const Color(0xFFD1FAE5);
    }
    return const Color(0xFFFEF3C7);
  }

  Color _iconColorForCategory(String name) {
    final lower = name.toLowerCase();
    if (lower.contains('correction')) return const Color(0xFF0284C7);
    if (lower.contains('ppf') || lower.contains('protection')) {
      return const Color(0xFF7C3AED);
    }
    if (lower.contains('ceramic')) return const Color(0xFFEA580C);
    if (lower.contains('wash') || lower.contains('spa')) {
      return const Color(0xFF059669);
    }
    return const Color(0xFFD97706);
  }

  void _showAddCategoryDialog() {
    final nameController = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add New Category', style: TextStyle(fontSize: 16)),
        content: TextField(
          controller: nameController,
          decoration: const InputDecoration(
            hintText: 'Category Name (e.g. Engine Detailing)',
            hintStyle: TextStyle(fontSize: 12),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryOrange,
            ),
            onPressed: () async {
              final trimmed = nameController.text.trim();
              if (trimmed.isNotEmpty) {
                await DatabaseService.instance.addCategory(
                  CategoryModel(
                    id: 'cat_${DateTime.now().millisecondsSinceEpoch}',
                    name: trimmed,
                    description: 'Custom detailing category',
                    servicesCount: 0,
                    isActive: true,
                  ),
                );
                if (!dialogContext.mounted) return;
                Navigator.pop(dialogContext);
              }
            },
            child: const Text('Add', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: AppColors.primaryOrange,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Category Management',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: StreamBuilder<List<CategoryModel>>(
        stream: DatabaseService.instance.getCategoriesStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              !snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primaryOrange),
            );
          }

          final categories = snapshot.data ?? [];

          return SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  height: 20,
                  decoration: const BoxDecoration(
                    color: AppColors.primaryOrange,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(24),
                      bottomRight: Radius.circular(24),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 44,
                        child: ElevatedButton.icon(
                          onPressed: _showAddCategoryDialog,
                          icon: const Icon(Icons.add,
                              color: Colors.white, size: 18),
                          label: const Text(
                            'ADD NEW CATEGORY',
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
                      const SizedBox(height: 20),
                      Text(
                        'ACTIVE CATEGORIES (${categories.length})',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF64748B),
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...categories.map((cat) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(14),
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
                          child: Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: _bgForCategory(cat.name),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(
                                  _iconForCategory(cat.name),
                                  color: _iconColorForCategory(cat.name),
                                  size: 22,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      cat.name,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${cat.servicesCount} Services Available',
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Switch(
                                value: cat.isActive,
                                activeThumbColor: const Color(0xFF10B981),
                                onChanged: (val) async {
                                  await DatabaseService.instance
                                      .toggleCategoryStatus(cat.id, val);
                                },
                              ),
                              IconButton(
                                tooltip: 'Delete Category',
                                icon: const Icon(
                                  Icons.delete_outline,
                                  size: 18,
                                  color: Colors.redAccent,
                                ),
                                onPressed: () async {
                                  await DatabaseService.instance
                                      .deleteCategory(cat.id);
                                },
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
