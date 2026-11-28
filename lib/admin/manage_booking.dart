import 'package:flutter/material.dart';

import '../resources/app_colors.dart';
import '../services/database_service.dart';

/// Figma Image 1 Screen 5 & Image 2 Screen 2: Manage Booking Status & Live Tracking
class ManageBookingScreen extends StatefulWidget {
  final String bookingId;
  final String customerName;
  final String serviceName;
  final String vehicleName;
  final String appointmentTime;
  final int amount;
  final String paymentMode;
  final String currentStatus;
  final bool isLiveTrackingMode;

  const ManageBookingScreen({
    super.key,
    this.bookingId = 'CCC-902311',
    this.customerName = 'Rahul Patel',
    this.serviceName = 'Ceramic Top Shield',
    this.vehicleName = 'Honda City (White)',
    this.appointmentTime = '18 Aug, 01:00 PM',
    this.amount = 6000,
    this.paymentMode = 'COD',
    this.currentStatus = 'PENDING',
    this.isLiveTrackingMode = false,
  });

  @override
  State<ManageBookingScreen> createState() => _ManageBookingScreenState();
}

class _ManageBookingScreenState extends State<ManageBookingScreen> {
  late String _selectedStatus;
  final TextEditingController _reasonController = TextEditingController();
  final TextEditingController _workNoteController =
      TextEditingController(text: 'Currently washing & interior clean...');

  // Live tracking step index (0 to 4)
  int _activeStep = 2;

  final List<Map<String, String>> _steps = [
    {
      'title': 'Booking Confirmed',
      'time': '11 Aug, 10:30 AM',
      'subtitle': 'Slot scheduled successfully',
    },
    {
      'title': 'Vehicle Reached Studio',
      'time': '11 Aug, 11:15 AM',
      'subtitle': 'Vehicle checked in by staff',
    },
    {
      'title': 'Work in Progress',
      'time': 'In progress now',
      'subtitle': 'Service application underway',
    },
    {
      'title': 'Quality Check',
      'time': 'Pending',
      'subtitle': 'Tap to mark as done',
    },
    {
      'title': 'Ready for Delivery',
      'time': 'Pending',
      'subtitle': 'Notify customer for pickup',
    },
    {
      'title': 'Completed',
      'time': 'Final step',
      'subtitle': 'Tap to mark booking completed',
    },
  ];

  @override
  void initState() {
    super.initState();
    _selectedStatus = widget.currentStatus == 'PENDING'
        ? 'In Progress (Start Wash)'
        : widget.currentStatus;
    final s = widget.currentStatus.toLowerCase();
    if (s.contains('complete')) {
      _activeStep = 5;
    } else if (s.contains('ready')) {
      _activeStep = 4;
    } else if (s.contains('quality')) {
      _activeStep = 3;
    } else if (s.contains('progress')) {
      _activeStep = 2;
    } else if (s.contains('reached')) {
      _activeStep = 1;
    } else {
      _activeStep = 0;
    }
  }

  @override
  void dispose() {
    _reasonController.dispose();
    _workNoteController.dispose();
    super.dispose();
  }

  void _saveStatus() async {
    final targetStatus = widget.isLiveTrackingMode
        ? (_steps[_activeStep]['title'] ?? 'Work in Progress')
        : _selectedStatus;

    try {
      // Syllabus Unit-6: Persist status update directly in Firebase Firestore
      await DatabaseService.instance.updateBookingStatus(
        widget.bookingId,
        targetStatus,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Booking #${widget.bookingId} updated to "$targetStatus" in Firestore!',
          ),
          backgroundColor: const Color(0xFF10B981),
        ),
      );
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Firestore Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isTracking = widget.isLiveTrackingMode;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: AppColors.primaryOrange,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          isTracking ? 'Update Status' : 'Manage Booking Status',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Orange Curved Banner Decoration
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
                  // Booking Summary Card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.03),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                '#${widget.bookingId}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryOrange,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              widget.appointmentTime,
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                widget.customerName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '₹${widget.amount}',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFEF3C7),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    widget.paymentMode,
                                    style: const TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFD97706),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${widget.serviceName} • Vehicle: ${widget.vehicleName}',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  if (!isTracking) ...[
                    // SELECT NEW STATUS (Radio Buttons)
                    const Text(
                      'SELECT NEW STATUS',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF64748B),
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 12),

                    RadioGroup<String>(
                      groupValue: _selectedStatus,
                      onChanged: (val) {
                        if (val != null) {
                          setState(() => _selectedStatus = val);
                        }
                      },
                      child: Column(
                        children: [
                          _buildStatusOption(
                            title: 'In Progress (Start Wash)',
                            value: 'In Progress (Start Wash)',
                          ),
                          const SizedBox(height: 10),
                          _buildStatusOption(
                            title: 'Completed (Wash Done)',
                            value: 'Completed (Wash Done)',
                          ),
                          const SizedBox(height: 10),
                          _buildStatusOption(
                            title: 'Cancel Booking',
                            value: 'Cancel Booking',
                            isDestructive: true,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),
                    const Text(
                      'CANCELLATION REASON (OPTIONAL)',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF64748B),
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _reasonController,
                      decoration: InputDecoration(
                        hintText: 'Enter reason (e.g. Customer not reachable)...',
                        hintStyle: const TextStyle(fontSize: 12, color: Colors.grey),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                        ),
                      ),
                    ),
                  ] else ...[
                    // MANAGE LIVE TRACKING (Stepper Timeline)
                    const Text(
                      'MANAGE LIVE TRACKING',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF64748B),
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 16),

                    ...List.generate(_steps.length, (index) {
                      final isCompleted = index < _activeStep;
                      final isCurrent = index == _activeStep;
                      final isLast = index == _steps.length - 1;

                      return InkWell(
                        onTap: () {
                          setState(() {
                            _activeStep = index;
                          });
                        },
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: 28,
                                  height: 28,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isCompleted
                                        ? const Color(0xFF10B981)
                                        : isCurrent
                                            ? AppColors.primaryOrange
                                            : Colors.white,
                                    border: Border.all(
                                      color: isCompleted
                                          ? const Color(0xFF10B981)
                                          : isCurrent
                                              ? AppColors.primaryOrange
                                              : const Color(0xFFCBD5E1),
                                      width: 2,
                                    ),
                                  ),
                                  child: Icon(
                                    isCompleted
                                        ? Icons.check
                                        : isCurrent
                                            ? Icons.circle
                                            : null,
                                    size: isCurrent ? 10 : 16,
                                    color: Colors.white,
                                  ),
                                ),
                                if (!isLast)
                                  Container(
                                    width: 2,
                                    height: 48,
                                    color: isCompleted
                                        ? const Color(0xFF10B981)
                                        : const Color(0xFFE2E8F0),
                                  ),
                              ],
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          _steps[index]['title']!,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: isCurrent
                                                ? AppColors.primaryOrange
                                                : Colors.black87,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        _steps[index]['time']!,
                                        style: const TextStyle(
                                          fontSize: 10,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 2),
                                  if (isCurrent && index == 2) ...[
                                    TextField(
                                      controller: _workNoteController,
                                      style: const TextStyle(fontSize: 12),
                                      decoration: InputDecoration(
                                        isDense: true,
                                        suffixIcon: const Icon(Icons.close, size: 16),
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 6),
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(6),
                                          borderSide: const BorderSide(
                                              color: Color(0xFFE2E8F0)),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                  ] else ...[
                                    Text(
                                      _steps[index]['subtitle']!,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    const SizedBox(height: 28),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],

                  const SizedBox(height: 32),
                  // Bottom UPDATE STATUS button
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: _saveStatus,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryOrange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'UPDATE STATUS',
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

  Widget _buildStatusOption({
    required String title,
    required String value,
    bool isDestructive = false,
  }) {
    final isSelected = _selectedStatus == value;

    return InkWell(
      onTap: () {
        setState(() {
          _selectedStatus = value;
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primaryOrange : const Color(0xFFE2E8F0),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Radio<String>(
              value: value,
              activeColor: AppColors.primaryOrange,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
            ),
            const SizedBox(width: 6),
            Text(
              title,
              style: TextStyle(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isDestructive ? Colors.red : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
