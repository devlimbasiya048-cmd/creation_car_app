import 'package:flutter/material.dart';

import '../resources/app_colors.dart';

/// Figma Image 3 Screen 3: Add New Offer
class AddOfferScreen extends StatefulWidget {
  const AddOfferScreen({super.key});

  @override
  State<AddOfferScreen> createState() => _AddOfferScreenState();
}

class _AddOfferScreenState extends State<AddOfferScreen> {
  final _codeController = TextEditingController(text: 'DIWALI50');
  final _titleController = TextEditingController(text: '50% OFF on Ceramic Coating');
  final _discountController = TextEditingController(text: '50% OFF');
  final _detailsController = TextEditingController(
    text: 'Valid across all premium ceramic and detailing packages for festival season.',
  );

  @override
  void dispose() {
    _codeController.dispose();
    _titleController.dispose();
    _discountController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  void _publishOffer() {
    if (_codeController.text.trim().isEmpty || _titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all offer details')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Offer published successfully!'),
        backgroundColor: Color(0xFF10B981),
      ),
    );
    Navigator.pop(context, {
      'code': _codeController.text.trim().toUpperCase(),
      'title': _titleController.text.trim(),
      'discount': _discountController.text.trim(),
      'details': _detailsController.text.trim(),
      'isActive': true,
    });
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
          'Add New Offer',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top Orange Header Curve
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
                  _buildLabel('COUPON CODE'),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _codeController,
                    textCapitalization: TextCapitalization.characters,
                    decoration: _buildInputDecoration('e.g. FESTIVE20'),
                  ),
                  const SizedBox(height: 18),

                  _buildLabel('OFFER TITLE'),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _titleController,
                    decoration: _buildInputDecoration('e.g. Flat 20% OFF on Detailing'),
                  ),
                  const SizedBox(height: 18),

                  _buildLabel('DISCOUNT PERCENTAGE'),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _discountController,
                    decoration: _buildInputDecoration('e.g. 20% OFF or ₹500 OFF'),
                  ),
                  const SizedBox(height: 18),

                  _buildLabel('OFFER DETAILS & VALIDITY'),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _detailsController,
                    maxLines: 3,
                    decoration: _buildInputDecoration('Enter offer terms, valid dates, etc.'),
                  ),
                  const SizedBox(height: 32),

                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: _publishOffer,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryOrange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'PUBLISH NEW OFFER',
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
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.bold,
        color: Color(0xFF64748B),
        letterSpacing: 0.8,
      ),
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
