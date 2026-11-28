import 'package:flutter/material.dart';

import '../models/service_model.dart';
import '../resources/app_colors.dart';
import '../services/database_service.dart';

/// Figma Image 3 Screen 1: Add New Service Form
class AddServiceScreen extends StatefulWidget {
  const AddServiceScreen({super.key});

  @override
  State<AddServiceScreen> createState() => _AddServiceScreenState();
}

class _AddServiceScreenState extends State<AddServiceScreen> {
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _durationController = TextEditingController();
  final _descController = TextEditingController();

  String _selectedCategory = 'Correction';
  bool _isActive = true;

  final List<String> _categories = [
    'Correction',
    'Protection (PPF)',
    'Ceramic Coating',
    'Washing & Spa',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _durationController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _saveService() async {
    if (_nameController.text.trim().isEmpty || _priceController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter service name and price')),
      );
      return;
    }

    final priceVal = double.tryParse(_priceController.text.trim().replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0.0;
    final durationVal = int.tryParse(RegExp(r'\d+').firstMatch(_durationController.text.trim())?.group(0) ?? '') ?? 60;
    final newService = ServiceModel(
      id: 'svc_${DateTime.now().millisecondsSinceEpoch}',
      name: _nameController.text.trim(),
      category: _selectedCategory,
      price: priceVal,
      durationMinutes: durationVal,
      rating: 5.0,
      reviewsCount: 1,
      description: _descController.text.trim().isEmpty
          ? 'Professional car care detailing service'
          : _descController.text.trim(),
      whatsIncluded: [
        'Complete deep surface preparation',
        'Certified premium car detailing process',
        'Quality inspection guarantee',
      ],
      isActive: _isActive,
      isWishlisted: false,
      warrantyPeriod: '1 Month',
      imagePath: _getImageForCategory(_selectedCategory),
    );

    try {
      // Syllabus Unit-6: Save new service to Firestore
      await DatabaseService.instance.addService(newService);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Firebase Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('New Service saved and published to Firebase successfully!'),
        backgroundColor: Color(0xFF10B981),
      ),
    );
    Navigator.pop(context, {
      'title': _nameController.text.trim(),
      'category': _selectedCategory,
      'desc': _descController.text.trim().isEmpty
          ? 'Professional car care detailing service'
          : _descController.text.trim(),
      'price': '₹${_priceController.text.trim().replaceAll('₹', '')}',
      'duration': _durationController.text.trim().isEmpty
          ? '60 min'
          : _durationController.text.trim(),
      'isActive': _isActive,
      'image': _getImageForCategory(_selectedCategory),
      'color': const Color(0xFFE0F2FE),
      'icon': Icons.auto_awesome_outlined,
      'iconColor': const Color(0xFF0284C7),
    });
  }

  String _getImageForCategory(String cat) {
    final lower = cat.toLowerCase();
    if (lower.contains('ppf') || lower.contains('protection')) {
      return 'assets/services/full_ppf.jpg';
    } else if (lower.contains('ceramic')) {
      return 'assets/services/nano_ceramic.jpg';
    } else if (lower.contains('wash') || lower.contains('spa')) {
      return 'assets/services/foam_wash.jpg';
    } else {
      return 'assets/services/aroma_therapy.jpg';
    }
  }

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
          'Add New Service',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Upload Service Image Dashed Box
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 28),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFFCBD5E1),
                  width: 1.5,
                  style: BorderStyle.solid,
                ),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(
                      color: Color(0xFFEFF6FF),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.cloud_upload_outlined, color: Color(0xFF3B82F6), size: 28),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Upload Service Image',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'PNG, JPG up to 2MB',
                    style: TextStyle(fontSize: 11, color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 2. Service Name *
            _buildLabel('Service Name *'),
            const SizedBox(height: 6),
            TextField(
              controller: _nameController,
              decoration: _buildInputDecoration('e.g. Premium Ceramic Coating'),
            ),
            const SizedBox(height: 16),

            // 3. Category *
            _buildLabel('Category *'),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedCategory,
                  isExpanded: true,
                  icon: const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                  items: _categories.map((cat) {
                    return DropdownMenuItem(value: cat, child: Text(cat, style: const TextStyle(fontSize: 13)));
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _selectedCategory = val);
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 4. Price & Duration Row
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Price (₹) *'),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _priceController,
                        keyboardType: TextInputType.number,
                        decoration: _buildInputDecoration('0.00'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Est. Duration *'),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _durationController,
                        decoration: _buildInputDecoration('e.g. 60 mins'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 5. Description
            _buildLabel('Description'),
            const SizedBox(height: 6),
            TextField(
              controller: _descController,
              maxLines: 3,
              decoration: _buildInputDecoration('Write a short description about this service...'),
            ),
            const SizedBox(height: 18),

            // 6. Make Service Active Toggle
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Make Service Active',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Customers can see and book this service',
                        style: TextStyle(fontSize: 10, color: Colors.grey),
                      ),
                    ],
                  ),
                  Switch(
                    value: _isActive,
                    activeThumbColor: const Color(0xFF10B981),
                    onChanged: (val) => setState(() => _isActive = val),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // 7. SAVE SERVICE Button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _saveService,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryOrange,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: const Text(
                  'SAVE SERVICE',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
    );
  }

  InputDecoration _buildInputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 12, color: Colors.grey),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.primaryOrange),
      ),
    );
  }
}
