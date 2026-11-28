import 'package:flutter/material.dart';

import '../resources/app_colors.dart';

/// Figma Image 3 Screen 5 & 6: Admin Profile Details & Edit
class AdminProfileScreen extends StatefulWidget {
  const AdminProfileScreen({super.key});

  @override
  State<AdminProfileScreen> createState() => _AdminProfileScreenState();
}

class _AdminProfileScreenState extends State<AdminProfileScreen> {
  bool _isEditing = false;

  final _studioNameController =
      TextEditingController(text: 'Creation Car Care');
  final _ownerNameController = TextEditingController(text: 'Dev Limbasiya');
  final _emailController = TextEditingController(text: 'admin@creation.com');
  final _phoneController = TextEditingController(text: '+91 98765 43210');
  final _addressController = TextEditingController(
      text: 'Nagrik Bank Chowk, Rajkot, Gujarat - 360001');

  @override
  void dispose() {
    _studioNameController.dispose();
    _ownerNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _saveChanges() {
    setState(() => _isEditing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Admin Details updated successfully!'),
        backgroundColor: Color(0xFF10B981),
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
          onPressed: () {
            if (_isEditing) {
              setState(() => _isEditing = false);
            } else {
              Navigator.pop(context);
            }
          },
        ),
        title: Text(
          _isEditing ? 'Edit Admin Details' : 'Admin Profile Details',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          if (!_isEditing)
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.white),
              onPressed: () => setState(() => _isEditing = true),
            ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top Orange Curved Banner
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
              child: _isEditing ? _buildEditForm() : _buildProfileView(),
            ),
          ],
        ),
      ),
    );
  }

  // Profile View (Screen 5)
  Widget _buildProfileView() {
    return Column(
      children: [
        const SizedBox(height: 10),
        // Avatar
        Center(
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(color: AppColors.primaryOrange, width: 2),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryOrange.withValues(alpha: 0.15),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Center(
              child: Text(
                'DL',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryOrange,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          _ownerNameController.text,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 2),
        const Text(
          'MASTER ADMINISTRATOR',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryOrange,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 28),

        // Info Card
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE2E8F0)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.02),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              _buildInfoRow(
                icon: Icons.store_mall_directory_outlined,
                label: 'Studio Name',
                value: _studioNameController.text,
              ),
              const Divider(height: 24, color: Color(0xFFF1F5F9)),
              _buildInfoRow(
                icon: Icons.mail_outline,
                label: 'Email Address',
                value: _emailController.text,
              ),
              const Divider(height: 24, color: Color(0xFFF1F5F9)),
              _buildInfoRow(
                icon: Icons.phone_outlined,
                label: 'Contact Number',
                value: _phoneController.text,
              ),
              const Divider(height: 24, color: Color(0xFFF1F5F9)),
              _buildInfoRow(
                icon: Icons.location_on_outlined,
                label: 'Location / Address',
                value: _addressController.text,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Edit Form (Screen 6)
  Widget _buildEditForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('BUSINESS / STUDIO NAME'),
        const SizedBox(height: 6),
        TextField(
          controller: _studioNameController,
          decoration: _buildInputDecoration(),
        ),
        const SizedBox(height: 16),

        _buildLabel('OWNER / MANAGER NAME'),
        const SizedBox(height: 6),
        TextField(
          controller: _ownerNameController,
          decoration: _buildInputDecoration(),
        ),
        const SizedBox(height: 16),

        _buildLabel('EMAIL ADDRESS'),
        const SizedBox(height: 6),
        TextField(
          controller: _emailController,
          decoration: _buildInputDecoration(),
        ),
        const SizedBox(height: 16),

        _buildLabel('CONTACT NUMBER'),
        const SizedBox(height: 6),
        TextField(
          controller: _phoneController,
          decoration: _buildInputDecoration(),
        ),
        const SizedBox(height: 16),

        _buildLabel('STUDIO LOCATION / ADDRESS'),
        const SizedBox(height: 6),
        TextField(
          controller: _addressController,
          maxLines: 2,
          decoration: _buildInputDecoration(),
        ),
        const SizedBox(height: 32),

        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            onPressed: _saveChanges,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryOrange,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: const Text(
              'UPDATE ADMIN DETAILS',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColors.primaryOrange, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 10, color: Colors.grey),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ],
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

  InputDecoration _buildInputDecoration() {
    return InputDecoration(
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
