import 'package:flutter/material.dart';

import '../controls/vehicle_card.dart';
import '../models/vehicle_model.dart';
import '../resources/app_colors.dart';
import '../services/database_service.dart';
import 'add_vehicle_screen.dart';

class VehiclesScreen extends StatefulWidget {
  final bool selectionMode;

  const VehiclesScreen({super.key, this.selectionMode = false});

  @override
  State<VehiclesScreen> createState() => _VehiclesScreenState();
}

class _VehiclesScreenState extends State<VehiclesScreen> {
  Future<void> _addVehicle() async {
    final vehicle = await Navigator.push<VehicleModel>(
      context,
      MaterialPageRoute(builder: (_) => const AddVehicleScreen()),
    );
    if (!mounted || vehicle == null) return;

    await DatabaseService.instance.addVehicle(vehicle);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${vehicle.brand} ${vehicle.model} saved to Firestore!'),
        backgroundColor: const Color(0xFF10B981),
      ),
    );
  }

  Future<void> _editVehicle(VehicleModel vehicle) async {
    final updatedVehicle = await Navigator.push<VehicleModel>(
      context,
      MaterialPageRoute(builder: (_) => AddVehicleScreen(vehicle: vehicle)),
    );
    if (!mounted || updatedVehicle == null) return;

    await DatabaseService.instance.updateVehicle(updatedVehicle);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            '${updatedVehicle.brand} ${updatedVehicle.model} updated in Firestore!'),
        backgroundColor: const Color(0xFF10B981),
      ),
    );
  }

  Future<void> _confirmDelete(VehicleModel vehicle) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete vehicle?'),
        content: Text(
          'Are you sure you want to delete ${vehicle.brand} ${vehicle.model}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (!mounted || shouldDelete != true) return;
    await DatabaseService.instance.deleteVehicle(vehicle.id);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content:
            Text('${vehicle.brand} ${vehicle.model} deleted from Firestore'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'My Vehicles',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (widget.selectionMode)
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Select a vehicle for your booking',
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            Expanded(
              child: StreamBuilder<List<VehicleModel>>(
                stream: DatabaseService.instance.getVehiclesStream(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting &&
                      !snapshot.hasData) {
                    return const Center(
                      child: CircularProgressIndicator(
                          color: AppColors.primaryOrange),
                    );
                  }

                  final vehicles = snapshot.data ?? [];
                  if (vehicles.isEmpty) {
                    return const Center(child: Text('No vehicles added yet.'));
                  }

                  return ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: vehicles.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 4),
                    itemBuilder: (context, index) {
                      final vehicle = vehicles[index];
                      return VehicleCard(
                        vehicle: vehicle,
                        onEdit: widget.selectionMode
                            ? null
                            : () => _editVehicle(vehicle),
                        onDelete: widget.selectionMode
                            ? null
                            : () => _confirmDelete(vehicle),
                        onSelect: widget.selectionMode
                            ? () => Navigator.pop(context, vehicle)
                            : null,
                      );
                    },
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: _addVehicle,
                  icon: const Icon(Icons.add, color: Colors.white),
                  label: const Text(
                    'ADD NEW VEHICLE',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryOrange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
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
}
