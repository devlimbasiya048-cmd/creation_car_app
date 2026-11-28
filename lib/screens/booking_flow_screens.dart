import 'package:flutter/material.dart';

import '../controls/app_bottom_nav.dart';
import '../models/booking_entry.dart';
import '../resources/app_colors.dart';
import '../services/database_service.dart';
import 'home_screen.dart';

class LiveTrackingScreen extends StatelessWidget {
  final BookingEntry booking;

  const LiveTrackingScreen({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    const steps = [
      ('Booking Confirmed', 'Your booking has been confirmed'),
      ('Vehicle Reached Studio', 'Vehicle checked in at the studio'),
      ('Work in Progress', 'Currently washing and applying your service'),
      ('Quality Check', 'Final quality inspection'),
      ('Ready for Delivery', 'Your vehicle is ready'),
    ];

    final s = booking.status.toLowerCase();
    final activeIdx = s.contains('complete') || s.contains('ready')
        ? 4
        : s.contains('quality')
            ? 3
            : s.contains('progress')
                ? 2
                : s.contains('reached')
                    ? 1
                    : 0;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Live Tracking'),
        actions: [
          IconButton(
            tooltip: 'Help',
            onPressed: () => _showHelp(context),
            icon: const Icon(Icons.help_outline),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _TrackingSummary(booking: booking),
          const SizedBox(height: 20),
          ...List.generate(steps.length, (index) {
            final complete = index < activeIdx;
            final current = index == activeIdx;
            return _TrackingStep(
              title: steps[index].$1,
              detail: steps[index].$2,
              isComplete: complete,
              isCurrent: current,
              isLast: index == steps.length - 1,
              time: index == 0
                  ? booking.appointment
                  : index == 1
                  ? 'Vehicle checked in'
                  : null,
            );
          }),
          const SizedBox(height: 24),
          InkWell(
            onTap: () => _showHelp(context),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE1E8F0)),
              ),
              child: const Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Need Help?',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Call Studio for updates',
                          style: TextStyle(
                            color: Color(0xFF66758C),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.help_outline, size: 19, color: Color(0xFF66758C)),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNav(selectedIndex: 4),
    );
  }

  void _showHelp(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Studio Support'),
        content: const Text(
          'Call Creation Car Care Studio at +91 98765 43210 for booking updates.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('CLOSE'),
          ),
        ],
      ),
    );
  }
}

class _TrackingSummary extends StatelessWidget {
  final BookingEntry booking;

  const _TrackingSummary({required this.booking});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE1E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'ORDER ID: #${booking.id}',
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF718198),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Text(
                'IN PROGRESS',
                style: TextStyle(
                  color: Color(0xFF079669),
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          Text(
            booking.vehicle,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 3),
          Text(
            booking.services.join(' + '),
            style: const TextStyle(fontSize: 11, color: Color(0xFF53657F)),
          ),
          const SizedBox(height: 8),
          Text(
            'Est. Completion: Today, 05:00 PM',
            style: const TextStyle(fontSize: 10, color: Color(0xFF53657F)),
          ),
        ],
      ),
    );
  }
}

class _TrackingStep extends StatelessWidget {
  final String title;
  final String detail;
  final bool isComplete;
  final bool isCurrent;
  final bool isLast;
  final String? time;

  const _TrackingStep({
    required this.title,
    required this.detail,
    required this.isComplete,
    required this.isCurrent,
    required this.isLast,
    this.time,
  });

  @override
  Widget build(BuildContext context) {
    final color = isComplete
        ? const Color(0xFF10B981)
        : isCurrent
        ? AppColors.primaryOrange
        : const Color(0xFFC9D5E4);
    return SizedBox(
      height: isLast ? 78 : 84,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 34,
            child: Column(
              children: [
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: isComplete ? color : Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: color,
                      width: isCurrent || !isComplete ? 2 : 0,
                    ),
                  ),
                  child: isComplete
                      ? const Icon(Icons.check, color: Colors.white, size: 14)
                      : isCurrent
                      ? const Icon(
                          Icons.circle,
                          color: AppColors.primaryOrange,
                          size: 9,
                        )
                      : null,
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: isComplete
                          ? const Color(0xFF10B981)
                          : const Color(0xFFDCE4EE),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: isCurrent
                          ? AppColors.primaryOrange
                          : isComplete
                          ? const Color(0xFF172033)
                          : const Color(0xFF8998AC),
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    time ?? detail,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF718198),
                      fontSize: 10,
                      height: 1.3,
                    ),
                  ),
                  if (time != null && isComplete)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        detail,
                        style: const TextStyle(
                          color: Color(0xFF718198),
                          fontSize: 9,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CancellationStatusScreen extends StatelessWidget {
  final BookingEntry booking;

  const CancellationStatusScreen({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Cancellation Status'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Spacer(),
              Container(
                width: 94,
                height: 94,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFE8E8),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle,
                  color: Color(0xFFEF4444),
                  size: 54,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Booking Cancelled!',
                style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 7),
              Text(
                'Your booking #${booking.id} has been cancelled successfully.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF718198),
                  fontSize: 12,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE1E8F0)),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ⓘ  Refund Information',
                      style: TextStyle(
                        color: Color(0xFF2875E3),
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'A cancellation fee of ₹99 has been applied. The remaining amount will be refunded to your original payment method in 2–3 days.',
                      style: TextStyle(
                        color: Color(0xFF53657F),
                        fontSize: 10,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryOrange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('GO TO MY BOOKINGS'),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: OutlinedButton(
                  onPressed: () => Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                    (route) => false,
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF53657F),
                    side: const BorderSide(color: Color(0xFFE1E8F0)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('BACK TO HOME'),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const AppBottomNav(selectedIndex: 4),
    );
  }
}

class RescheduleBookingScreen extends StatefulWidget {
  final BookingEntry booking;

  const RescheduleBookingScreen({super.key, required this.booking});

  @override
  State<RescheduleBookingScreen> createState() =>
      _RescheduleBookingScreenState();
}

class _RescheduleBookingScreenState extends State<RescheduleBookingScreen> {
  int selectedDate = 19;
  String selectedSlot = '10:30 AM';

  static const slots = [
    '08:00 AM',
    '10:30 AM',
    '11:30 AM',
    '01:00 PM',
    '03:00 PM',
    '04:30 PM',
    '06:00 PM',
    '07:30 PM',
  ];

  Future<void> _confirmReschedule() async {
    final newDate = '$selectedDate October 2026';
    widget.booking
      ..appointment = '$newDate, $selectedSlot'
      ..status = 'UPCOMING';
    await DatabaseService.instance.rescheduleBooking(
      widget.booking.id,
      newDate,
      selectedSlot,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Booking rescheduled in Firestore successfully.'),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Reschedule Booking'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF8EF),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.primaryOrange),
            ),
            child: Text(
              'RESCHEDULING FOR\n#${widget.booking.id} • ${widget.booking.services.join(', ')}',
              style: const TextStyle(
                color: AppColors.primaryOrange,
                fontSize: 11,
                fontWeight: FontWeight.bold,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Select New Date',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
              Text(
                'October 2026',
                style: TextStyle(
                  color: AppColors.primaryOrange,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 66,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: List.generate(6, (index) {
                final day = 18 + index;
                final date = DateTime(2026, 10, day);
                const weekdays = [
                  'Mon',
                  'Tue',
                  'Wed',
                  'Thu',
                  'Fri',
                  'Sat',
                  'Sun',
                ];
                final selected = selectedDate == day;
                return GestureDetector(
                  onTap: () => setState(() => selectedDate = day),
                  child: Container(
                    width: 52,
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      color: selected ? AppColors.primaryOrange : Colors.white,
                      borderRadius: BorderRadius.circular(11),
                      border: Border.all(
                        color: selected
                            ? AppColors.primaryOrange
                            : const Color(0xFFE1E8F0),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          weekdays[date.weekday - 1],
                          style: TextStyle(
                            color: selected ? Colors.white70 : Colors.grey,
                            fontSize: 10,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$day',
                          style: TextStyle(
                            color: selected ? Colors.white : Colors.black87,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 22),
          _SlotSection(
            title: 'Morning Slots',
            slots: slots.take(3).toList(),
            selectedSlot: selectedSlot,
            onSelect: (slot) => setState(() => selectedSlot = slot),
          ),
          const SizedBox(height: 16),
          _SlotSection(
            title: 'Afternoon Slots',
            slots: slots.sublist(3, 6),
            selectedSlot: selectedSlot,
            onSelect: (slot) => setState(() => selectedSlot = slot),
          ),
          const SizedBox(height: 16),
          _SlotSection(
            title: 'Evening Slots',
            slots: slots.sublist(6),
            selectedSlot: selectedSlot,
            onSelect: (slot) => setState(() => selectedSlot = slot),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
          color: Colors.white,
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'New Selected Slot',
                      style: TextStyle(color: Color(0xFF718198), fontSize: 10),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '$selectedDate Oct, $selectedSlot',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: _confirmReschedule,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryOrange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 13,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9),
                  ),
                ),
                child: const Text(
                  'CONFIRM RESCHEDULE',
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SlotSection extends StatelessWidget {
  final String title;
  final List<String> slots;
  final String selectedSlot;
  final ValueChanged<String> onSelect;

  const _SlotSection({
    required this.title,
    required this.slots,
    required this.selectedSlot,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 9),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: slots.map((slot) {
            final selected = selectedSlot == slot;
            return GestureDetector(
              onTap: () => onSelect(slot),
              child: Container(
                width: 92,
                padding: const EdgeInsets.symmetric(vertical: 10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? const Color(0xFFFFF4E7) : Colors.white,
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(
                    color: selected
                        ? AppColors.primaryOrange
                        : const Color(0xFFE1E8F0),
                  ),
                ),
                child: Text(
                  slot,
                  style: TextStyle(
                    color: selected ? AppColors.primaryOrange : Colors.black87,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
