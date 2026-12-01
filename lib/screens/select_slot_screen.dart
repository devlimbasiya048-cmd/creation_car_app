import 'package:flutter/material.dart';

import '../models/vehicle_model.dart';
import '../resources/app_colors.dart';
import 'payment_screen.dart';
import 'vehicles_screen.dart';

/// Syllabus Topic: CE935 Unit-3 (Input: Date Time - showDatePicker, showTimePicker)
class SelectSlotScreen extends StatefulWidget {
  final int totalAmount;
  final List<String> serviceNames;

  const SelectSlotScreen({
    super.key,
    required this.totalAmount,
    required this.serviceNames,
  });

  @override
  State<SelectSlotScreen> createState() => _SelectSlotScreenState();
}

class _SelectSlotScreenState extends State<SelectSlotScreen> {
  VehicleModel selectedVehicle = const VehicleModel(
    id: 'creta',
    type: 'Car',
    brand: 'Hyundai',
    model: 'Creta',
    registrationNumber: 'GJ 03 AB 1234',
    isPrimary: 'Yes',
    color: 'White',
  );
  int selectedDateIndex = 0;
  String selectedSlot = '10:30 AM';
  DateTime? _customDateTime;
  TimeOfDay? _customTime;

  // ignore: unused_field
  static const List<String> _monthNames = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];
  // ignore: unused_field
  static const List<String> _fullMonthNames = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];

  // ignore: unused_field
  late final DateTime _baseDate = DateTime.now();

  // Syllabus Topic: CE935 Unit-3 (Input: Date Time - showDatePicker dialog)
  Future<void> _pickCustomDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primaryOrange,
              onPrimary: Colors.white,
              onSurface: Colors.black87,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _customDateTime = picked;
      });
    }
  }

  // Syllabus Topic: CE935 Unit-3 (Input: Date Time - showTimePicker dialog)
  Future<void> _pickCustomTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 10, minute: 30),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primaryOrange,
              onPrimary: Colors.white,
              onSurface: Colors.black87,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _customTime = picked;
        selectedSlot = picked.format(context);
      });
    }
  }

  late final List<Map<String, String>> dateList = List.generate(31, (index) {
    final date = DateTime(2026, 10, index + 1);
    const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return {
      'day': weekdays[date.weekday - 1],
      'date': '${date.day}',
      'full': '${date.day} Oct',
    };
  });

  // Time slots categories
  final List<String> morningSlots = ['08:00 AM', '10:30 AM', '11:30 AM'];
  final List<String> afternoonSlots = ['01:00 PM', '03:00 PM', '04:30 PM'];
  final List<String> eveningSlots = ['06:00 PM', '07:30 PM'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
            size: 18,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Select Date & Slot',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Vehicle Info Card
            _buildVehicleCard(),
            const SizedBox(height: 20),

            // Select Date Header Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Select Date',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  _customDateTime != null
                      ? '${_customDateTime!.day}/${_customDateTime!.month}/${_customDateTime!.year}'
                      : 'October 2026',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryOrange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Date Selector List
            SizedBox(
              height: 65,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: dateList.length,
                itemBuilder: (context, index) {
                  final isSelected = _customDateTime == null && selectedDateIndex == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedDateIndex = index;
                        _customDateTime = null; // revert to quick selection
                      });
                    },
                    child: Container(
                      width: 50,
                      margin: const EdgeInsets.only(right: 10),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primaryOrange
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primaryOrange
                              : const Color(0xFFE2E8F0),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            dateList[index]['day']!,
                            style: TextStyle(
                              fontSize: 11,
                              color: isSelected ? Colors.white70 : Colors.grey,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            dateList[index]['date']!,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: isSelected ? Colors.white : Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),

            // Syllabus Topic: CE935 Unit-3 Date & Time Picker Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickCustomDate,
                    icon: const Icon(Icons.calendar_month, size: 16, color: AppColors.primaryOrange),
                    label: Text(
                      _customDateTime != null
                          ? '${_customDateTime!.day}/${_customDateTime!.month}/${_customDateTime!.year}'
                          : 'Calendar Picker',
                      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.primaryOrange),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.primaryOrange),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickCustomTime,
                    icon: const Icon(Icons.access_time_filled, size: 16, color: AppColors.primaryOrange),
                    label: Text(
                      _customTime != null ? _customTime!.format(context) : 'Custom Time',
                      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.primaryOrange),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.primaryOrange),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Morning Slots
            const Text(
              'Morning Slots',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),
            _buildSlotGrid(morningSlots),
            const SizedBox(height: 16),

            // Afternoon Slots
            const Text(
              'Afternoon Slots',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),
            _buildSlotGrid(afternoonSlots),
            const SizedBox(height: 16),

            // Evening Slots
            const Text(
              'Evening Slots',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),
            _buildSlotGrid(eveningSlots),
            const SizedBox(height: 20),
          ],
        ),
      ),

      // Bottom Bar with Dynamic Selected Details and Proceed Button
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Selected Slot',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _customDateTime != null
                        ? '${_customDateTime!.day}/${_customDateTime!.month}, $selectedSlot'
                        : '${dateList[selectedDateIndex]['full']}, $selectedSlot',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  final appointment = _selectedAppointment;
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PaymentScreen(
                        totalAmount: widget.totalAmount,
                        serviceNames: widget.serviceNames,
                        vehicleName:
                            '${selectedVehicle.brand} ${selectedVehicle.model} '
                            '(${selectedVehicle.registrationNumber})',
                        appointment: appointment,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryOrange,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'PROCEED TO PAY',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String get _selectedAppointment {
    if (_customDateTime != null) {
      final date = _customDateTime!;
      const weekdays = [
        'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday',
      ];
      return '${weekdays[date.weekday - 1]}, ${date.day}/${date.month}/${date.year} at $selectedSlot';
    }
    final date = DateTime(2026, 10, selectedDateIndex + 1);
    const weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return '${weekdays[date.weekday - 1]}, ${date.day} October 2026 at $selectedSlot';
  }

  // Vehicle Card Builder Widget
  Widget _buildVehicleCard() {
    final isPrimary = selectedVehicle.isPrimary == 'Yes';
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.primaryOrange.withValues(alpha: 0.8),
          width: 1.2,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'BOOKING FOR VEHICLE',
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${selectedVehicle.brand} ${selectedVehicle.model} '
                '(${selectedVehicle.registrationNumber})',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              if (isPrimary)
                const Row(
                  children: [
                    CircleAvatar(radius: 3, backgroundColor: Color(0xFF10B981)),
                    SizedBox(width: 4),
                    Text(
                      'Primary Vehicle',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF10B981),
                      ),
                    ),
                  ],
                ),
            ],
          ),
          GestureDetector(
            onTap: () async {
              final vehicle = await Navigator.push<VehicleModel>(
                context,
                MaterialPageRoute(
                  builder: (_) => const VehiclesScreen(selectionMode: true),
                ),
              );
              if (!mounted || vehicle == null) return;
              setState(() {
                selectedVehicle = vehicle;
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF3E0),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Change',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryOrange,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Time Slot Grid Builder Widget
  Widget _buildSlotGrid(List<String> slots) {
    return Row(
      children: slots.map((slot) {
        final isSelected = selectedSlot == slot;

        return Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                selectedSlot = slot;
              });
            },
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFFFF3E0) : Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isSelected
                      ? AppColors.primaryOrange
                      : const Color(0xFFE2E8F0),
                ),
              ),
              child: Center(
                child: Text(
                  slot,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: isSelected
                        ? AppColors.primaryOrange
                        : Colors.black87,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
