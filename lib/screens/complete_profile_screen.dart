import 'package:flutter/material.dart';

import '../models/user_model.dart';
import '../models/vehicle_model.dart';
import '../resources/app_colors.dart';
import '../services/database_service.dart';
import 'main_navigation_screen.dart';

class CompleteProfileScreen extends StatefulWidget {
  final String? name;
  final String? mobile;
  final bool isFromProfile;

  const CompleteProfileScreen({
    super.key,
    this.name,
    this.mobile,
    this.isFromProfile = false,
  });

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController mobileController;
  final vehicleNumberController = TextEditingController();

  String selectedVehicleType = 'Car';
  String? selectedModel;

  final List<String> carModels = [
    'Hyundai Creta',
    'Honda City',
    'Maruti Swift',
    'Tata Nexon',
    'Mahindra Thar',
    'Kia Seltos',
    'Toyota Fortuner',
    'Tata Punch',
  ];

  final List<String> bikeModels = [
    'Royal Enfield Classic 350',
    'Honda Activa 6G',
    'TVS Jupiter',
    'Yamaha YZF R15',
    'Hero Splendor Plus',
    'KTM Duke 200',
  ];

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.name ?? '');
    mobileController = TextEditingController(text: widget.mobile ?? '');
  }

  @override
  void dispose() {
    nameController.dispose();
    mobileController.dispose();
    vehicleNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentModels = selectedVehicleType == 'Car' ? carModels : bikeModels;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          widget.isFromProfile ? 'Edit Profile' : 'Complete Profile',
          style: const TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile Picture Avatar
                Center(
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CircleAvatar(
                        radius: 36,
                        backgroundColor: Colors.grey.shade200,
                        child: const Icon(Icons.person, size: 48, color: Colors.grey),
                      ),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: AppColors.primaryOrange,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.camera_alt,
                          color: Colors.white,
                          size: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Personal Details Section
                const Text(
                  'Personal Details',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),

                // Name Input Field
                _buildLabel('Full Name'),
                const SizedBox(height: 6),
                TextFormField(
                  controller: nameController,
                  decoration: _buildInputDecoration('Enter your full name'),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your full name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                // Mobile Input Field
                _buildLabel('Mobile Number'),
                const SizedBox(height: 6),
                TextFormField(
                  controller: mobileController,
                  keyboardType: TextInputType.phone,
                  decoration: _buildInputDecoration('Enter mobile number'),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter mobile number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),

                // Vehicle Details Header
                Row(
                  children: [
                    const Text(
                      'Vehicle Details',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '(Optional)',
                      style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Vehicle Type Selection (Car / Bike)
                _buildLabel('Vehicle Type'),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          setState(() {
                            selectedVehicleType = 'Car';
                            selectedModel = null;
                          });
                        },
                        icon: const Icon(Icons.directions_car, size: 18),
                        label: const Text('Car'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: selectedVehicleType == 'Car'
                              ? AppColors.primaryOrange
                              : Colors.grey,
                          side: BorderSide(
                            color: selectedVehicleType == 'Car'
                                ? AppColors.primaryOrange
                                : Colors.grey.shade300,
                          ),
                          backgroundColor: selectedVehicleType == 'Car'
                              ? const Color(0xFFFFF6EA)
                              : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          setState(() {
                            selectedVehicleType = 'Bike';
                            selectedModel = null;
                          });
                        },
                        icon: const Icon(Icons.two_wheeler, size: 18),
                        label: const Text('Bike'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: selectedVehicleType == 'Bike'
                              ? AppColors.primaryOrange
                              : Colors.grey,
                          side: BorderSide(
                            color: selectedVehicleType == 'Bike'
                                ? AppColors.primaryOrange
                                : Colors.grey.shade300,
                          ),
                          backgroundColor: selectedVehicleType == 'Bike'
                              ? const Color(0xFFFFF6EA)
                              : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Vehicle Model Dropdown
                _buildLabel('$selectedVehicleType Make & Model'),
                const SizedBox(height: 6),
                DropdownButtonFormField<String>(
                  initialValue: selectedModel,
                  hint: Text(
                    'Select $selectedVehicleType Model',
                    style: const TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                  decoration: _buildInputDecoration(''),
                  icon: const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                  items: currentModels.map((model) {
                    return DropdownMenuItem<String>(
                      value: model,
                      child: Text(model, style: const TextStyle(fontSize: 13)),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedModel = value;
                    });
                  },
                ),
                const SizedBox(height: 12),

                // Vehicle Number Field
                _buildLabel('Vehicle Number'),
                const SizedBox(height: 6),
                TextFormField(
                  controller: vehicleNumberController,
                  decoration: _buildInputDecoration('e.g. GJ 03 AB 1234'),
                ),
                const SizedBox(height: 30),

                // Submit Button
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        final current = DatabaseService.instance.currentUser;
                        final updatedUser = UserModel(
                          id: current.id,
                          name: nameController.text.trim(),
                          email: current.email,
                          phone: mobileController.text.trim(),
                          profileImage: current.profileImage,
                          isBlocked: current.isBlocked,
                          totalBookings: current.totalBookings,
                          totalSpent: current.totalSpent,
                        );
                        await DatabaseService.instance
                            .saveUser(updatedUser, setAsCurrent: true);

                        if (selectedModel != null &&
                            vehicleNumberController.text.trim().isNotEmpty) {
                          final parts = selectedModel!.split(' ');
                          final brand = parts.first;
                          final model = parts.length > 1
                              ? parts.sublist(1).join(' ')
                              : selectedModel!;
                          await DatabaseService.instance.addVehicle(
                            VehicleModel(
                              id: 'veh_${DateTime.now().millisecondsSinceEpoch}',
                              type: selectedVehicleType,
                              brand: brand,
                              model: model,
                              registrationNumber:
                                  vehicleNumberController.text.trim(),
                              isPrimary: 'Yes',
                            ),
                          );
                        }

                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Profile Saved to Firestore!'),
                            backgroundColor: Colors.green,
                          ),
                        );

                        // If opened from Profile screen, go back; otherwise go to Home screen
                        if (widget.isFromProfile) {
                          Navigator.pop(context);
                        } else {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const MainNavigationScreen()),
                          );
                        }
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryOrange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      widget.isFromProfile ? 'SAVE CHANGES' : 'SAVE & CONTINUE',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Helper method for form field labels
  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      ),
    );
  }

  // Helper method for input field decoration
  InputDecoration _buildInputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      filled: true,
      fillColor: const Color(0xFFF8FAFC),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.primaryOrange, width: 1.5),
      ),
    );
  }
}