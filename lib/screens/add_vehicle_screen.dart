import 'package:flutter/material.dart';

import '../models/vehicle_model.dart';

class AddVehicleScreen extends StatefulWidget {
  final VehicleModel? vehicle;

  const AddVehicleScreen({super.key, this.vehicle});

  @override
  State<AddVehicleScreen> createState() => _AddVehicleScreenState();
}

class _AddVehicleScreenState extends State<AddVehicleScreen> {
  final _formKey = GlobalKey<FormState>();

  String selectedVehicleType = 'Car'; // 'Car' or 'Bike'
  String? selectedBrand;
  final TextEditingController modelController = TextEditingController();
  final TextEditingController regNumberController = TextEditingController();
  bool isPrimaryVehicle = true;

  // Car and Bike Brands Lists
  final List<String> carBrands = [
    'Hyundai',
    'Tata',
    'Maruti Suzuki',
    'Honda',
    'Kia',
    'Mahindra',
  ];
  final List<String> bikeBrands = [
    'Royal Enfield',
    'Honda',
    'TVS',
    'Yamaha',
    'Hero',
    'KTM',
  ];

  @override
  void initState() {
    super.initState();
    final vehicle = widget.vehicle;
    if (vehicle == null) {
      _loadDefaultData('Car');
    } else {
      selectedVehicleType = vehicle.type;
      selectedBrand = vehicle.brand;
      modelController.text = vehicle.model;
      regNumberController.text = vehicle.registrationNumber;
      isPrimaryVehicle = vehicle.isPrimary == 'Yes';
    }
  }

  // Load default screen values based on selected vehicle type
  void _loadDefaultData(String type) {
    selectedVehicleType = type;
    if (type == 'Car') {
      selectedBrand = carBrands.first;
      modelController.text = 'Creta';
      regNumberController.text = 'GJ 03 AB 1234';
      isPrimaryVehicle = true;
    } else {
      selectedBrand = bikeBrands.first;
      modelController.text = 'Classic 350';
      regNumberController.text = 'GJ 03 XY 9876';
      isPrimaryVehicle = false;
    }
  }

  @override
  void dispose() {
    modelController.dispose();
    regNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<String> currentBrands = selectedVehicleType == 'Car'
        ? carBrands
        : bikeBrands;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
            size: 18,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.vehicle == null
              ? (selectedVehicleType == 'Car' ? 'Add New Car' : 'Add New Bike')
              : 'Update Vehicle',
          style: const TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.03),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Vehicle Type Selector (Car / Bike)
                        _buildSectionLabel('VEHICLE TYPE'),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1F5F9),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              Expanded(child: _buildTypeTab('Car')),
                              Expanded(child: _buildTypeTab('Bike')),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Brand Dropdown
                        _buildSectionLabel('BRAND'),
                        const SizedBox(height: 8),
                        DropdownButtonFormField<String>(
                          initialValue: currentBrands.contains(selectedBrand)
                              ? selectedBrand
                              : currentBrands.first,
                          decoration: _buildInputDecoration(),
                          icon: const Icon(
                            Icons.keyboard_arrow_down,
                            color: Colors.black54,
                          ),
                          items: currentBrands.map((brand) {
                            return DropdownMenuItem<String>(
                              value: brand,
                              child: Text(
                                brand,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              selectedBrand = value;
                            });
                          },
                        ),
                        const SizedBox(height: 20),

                        // Model Name Text Field
                        _buildSectionLabel('MODEL NAME'),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: modelController,
                          decoration: _buildInputDecoration(),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter model name';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),

                        // Registration Number Field with IND Tag
                        _buildSectionLabel('REGISTRATION NUMBER'),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: regNumberController,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.8,
                          ),
                          decoration: _buildInputDecoration(
                            prefixWidget: Container(
                              margin: const EdgeInsets.only(right: 12),
                              width: 32,
                              height: 48,
                              decoration: const BoxDecoration(
                                color: Color(0xFF2563EB),
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(10),
                                  bottomLeft: Radius.circular(10),
                                ),
                              ),
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CircleAvatar(
                                    radius: 3,
                                    backgroundColor: Colors.amber,
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'IND',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 8,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter vehicle registration number';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),

                        // Set Primary Vehicle Switch
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Set as primary vehicle',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            Switch(
                              value: isPrimaryVehicle,
                              activeThumbColor: const Color(0xFF10B981),
                              onChanged: (value) {
                                setState(() {
                                  isPrimaryVehicle = value;
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Save Vehicle Button at Bottom
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.pop(
                        context,
                        VehicleModel(
                          id:
                              widget.vehicle?.id ??
                              DateTime.now().microsecondsSinceEpoch.toString(),
                          type: selectedVehicleType,
                          brand: selectedBrand ?? currentBrands.first,
                          model: modelController.text.trim(),
                          registrationNumber: regNumberController.text.trim(),
                          isPrimary: isPrimaryVehicle ? 'Yes' : 'No',
                          color: widget.vehicle?.color,
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF8A00),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    widget.vehicle == null
                        ? (selectedVehicleType == 'Car'
                              ? 'SAVE VEHICLE'
                              : 'SAVE BIKE')
                        : 'SAVE CHANGES',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Section Label Helper
  Widget _buildSectionLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.bold,
        color: Color(0xFF64748B),
        letterSpacing: 0.5,
      ),
    );
  }

  // Segmented Type Tab Helper
  Widget _buildTypeTab(String type) {
    final isSelected = selectedVehicleType == type;
    return GestureDetector(
      onTap: () {
        setState(() {
          _loadDefaultData(type);
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: isSelected
              ? Border.all(color: const Color(0xFFFF8A00), width: 1.5)
              : null,
        ),
        child: Center(
          child: Text(
            type,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: isSelected
                  ? const Color(0xFFFF8A00)
                  : Colors.grey.shade600,
            ),
          ),
        ),
      ),
    );
  }

  // Input Field Helper
  InputDecoration _buildInputDecoration({Widget? prefixWidget}) {
    return InputDecoration(
      prefixIcon: prefixWidget,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      filled: true,
      fillColor: Colors.white,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFFF8A00), width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.red),
      ),
    );
  }
}
