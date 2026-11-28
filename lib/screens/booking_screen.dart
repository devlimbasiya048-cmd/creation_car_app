import 'package:flutter/material.dart';

import '../controls/app_bottom_nav.dart';
import '../models/booking_entry.dart';
import '../models/booking_model.dart';
import '../resources/app_colors.dart';
import '../services/database_service.dart';
import 'booking_flow_screens.dart';

class BookingScreen extends StatefulWidget {
  final bool isTab;

  const BookingScreen({super.key, this.isTab = false});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  bool showHistory = false;

  Future<void> _openTracking(BookingEntry booking) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LiveTrackingScreen(booking: booking),
      ),
    );
    if (mounted) setState(() {});
  }

  Future<void> _openReschedule(BookingEntry booking) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RescheduleBookingScreen(booking: booking),
      ),
    );
    if (mounted) setState(() {});
  }

  Future<void> _cancelBooking(BookingEntry booking) async {
    final cancel = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheetContext) => _CancelBookingSheet(booking: booking),
    );
    if (!mounted || cancel != true) return;

    booking.status = 'CANCELLED';
    await DatabaseService.instance
        .updateBookingStatus(booking.id, 'Cancelled');
    if (!mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CancellationStatusScreen(booking: booking),
      ),
    );
    if (mounted) setState(() {});
  }

  void _showDetails(BookingEntry booking) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Booking Details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DetailLine(label: 'Booking ID', value: '#${booking.id}'),
            _DetailLine(label: 'Services', value: booking.services.join(', ')),
            _DetailLine(label: 'Studio', value: booking.studio),
            _DetailLine(label: 'Vehicle', value: booking.vehicle),
            _DetailLine(label: 'Scheduled for', value: booking.appointment),
            _DetailLine(label: 'Payment', value: booking.paymentMethod),
            _DetailLine(label: 'Total', value: '₹${booking.amount}'),
          ],
        ),
        actions: [
          if (booking.isHistory)
            TextButton(
              onPressed: () async {
                Navigator.pop(dialogContext);
                await DatabaseService.instance.deleteBooking(booking.id);
                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Booking #${booking.id} deleted'),
                  ),
                );
              },
              child: const Text('DELETE', style: TextStyle(color: Colors.red)),
            ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('CLOSE'),
          ),
        ],
      ),
    );
  }

  Future<void> _rateBooking(BookingEntry booking, int rating) async {
    setState(() {
      booking.rating = rating;
      booking.reviewed = true;
    });
    await DatabaseService.instance.rateBooking(booking.id, rating);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'My Bookings',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Row(
              children: [
                Expanded(
                  child: _BookingTab(
                    label: 'Upcoming',
                    selected: !showHistory,
                    onTap: () => setState(() => showHistory = false),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _BookingTab(
                    label: 'History',
                    selected: showHistory,
                    onTap: () => setState(() => showHistory = true),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder<List<BookingModel>>(
              stream: DatabaseService.instance.getBookingsStream(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting &&
                    !snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(
                        color: AppColors.primaryOrange),
                  );
                }

                final bookings = (snapshot.data ?? [])
                    .map(BookingEntry.fromBookingModel)
                    .where((b) => b.isHistory == showHistory)
                    .toList();

                if (bookings.isEmpty) {
                  return Center(
                    child: Text(
                      showHistory
                          ? 'No completed bookings yet.'
                          : 'No upcoming bookings.',
                      style: const TextStyle(color: Colors.black54),
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: bookings.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final booking = bookings[index];
                    return _BookingCard(
                      booking: booking,
                      showHistory: showHistory,
                      onTrack: () => _openTracking(booking),
                      onDetails: () => _showDetails(booking),
                      onCancel: () => _cancelBooking(booking),
                      onReschedule: () => _openReschedule(booking),
                      onRate: (rating) => _rateBooking(booking, rating),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: widget.isTab ? null : const AppBottomNav(selectedIndex: 4),
    );
  }
}

class _BookingTab extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _BookingTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryOrange : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: selected ? AppColors.primaryOrange : const Color(0xFFE1E8F0),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : const Color(0xFF53657F),
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  final BookingEntry booking;
  final bool showHistory;
  final VoidCallback onTrack;
  final VoidCallback onDetails;
  final VoidCallback onCancel;
  final VoidCallback onReschedule;
  final ValueChanged<int> onRate;

  const _BookingCard({
    required this.booking,
    required this.showHistory,
    required this.onTrack,
    required this.onDetails,
    required this.onCancel,
    required this.onReschedule,
    required this.onRate,
  });

  @override
  Widget build(BuildContext context) {
    final active = booking.status == 'IN PROGRESS';
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE1E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '#${booking.id}',
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFF8190A6),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      booking.services.join(' + '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF172033),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              _StatusBadge(status: booking.status),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            booking.studio,
            style: const TextStyle(fontSize: 10, color: Color(0xFF8290A5)),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 9),
            child: Divider(height: 1, color: Color(0xFFEDF1F6)),
          ),
          if (showHistory)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    booking.status == 'CANCELLED'
                        ? 'Cancelled'
                        : 'Delivered on: ${booking.appointment}',
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF53657F),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  '₹${booking.amount}',
                  style: const TextStyle(
                    color: AppColors.primaryOrange,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ],
            )
          else ...[
            const Text(
              'Scheduled for:',
              style: TextStyle(
                fontSize: 10,
                color: Color(0xFF53657F),
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 2),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    booking.appointment,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF172033),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  '₹${booking.amount}',
                  style: const TextStyle(
                    color: AppColors.primaryOrange,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 10),
          if (showHistory)
            booking.reviewed
                ? Row(
                    children: [
                      const Icon(Icons.check, color: Colors.green, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        'Reviewed (₹50)',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.green.shade700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      _Stars(rating: booking.rating),
                    ],
                  )
                : _ReviewBar(onRate: onRate)
          else if (active)
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onTrack,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primaryOrange,
                      side: const BorderSide(color: AppColors.primaryOrange),
                      minimumSize: const Size(0, 38),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    child: const Text('Live Tracking', style: TextStyle(fontSize: 11)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: onDetails,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryOrange,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      minimumSize: const Size(0, 38),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    child: const Text('View Details', style: TextStyle(fontSize: 11)),
                  ),
                ),
              ],
            )
          else
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onCancel,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFE5484D),
                      side: const BorderSide(color: Color(0xFFDCE3EC)),
                      minimumSize: const Size(0, 38),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    child: const Text('Cancel', style: TextStyle(fontSize: 11)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: onReschedule,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryOrange,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      minimumSize: const Size(0, 38),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    child: const Text('Reschedule', style: TextStyle(fontSize: 11)),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final inProgress = status == 'IN PROGRESS';
    final cancelled = status == 'CANCELLED';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: cancelled
            ? const Color(0xFFFFEBEE)
            : inProgress
                ? const Color(0xFFE8FFF5)
                : const Color(0xFFF0F4F8),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: cancelled
              ? const Color(0xFFE5484D)
              : inProgress
                  ? const Color(0xFF079669)
                  : const Color(0xFF60718A),
          fontSize: 8,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _ReviewBar extends StatelessWidget {
  final ValueChanged<int> onRate;

  const _ReviewBar({required this.onRate});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8EF),
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: const Color(0xFFFFE4C3)),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              'Rate your experience:',
              style: TextStyle(
                color: AppColors.primaryOrange,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          _Stars(onRate: onRate),
        ],
      ),
    );
  }
}

class _Stars extends StatelessWidget {
  final int rating;
  final ValueChanged<int>? onRate;

  const _Stars({this.rating = 0, this.onRate});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        5,
        (index) => GestureDetector(
          onTap: onRate == null ? null : () => onRate!(index + 1),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 1),
            child: Icon(
              Icons.star,
              size: 17,
              color: index < rating
                  ? AppColors.primaryOrange
                  : const Color(0xFFD9E0E9),
            ),
          ),
        ),
      ),
    );
  }
}

class _CancelBookingSheet extends StatelessWidget {
  final BookingEntry booking;

  const _CancelBookingSheet({required this.booking});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 42,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFD6DEE8),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(height: 22),
            Container(
              width: 52,
              height: 52,
              decoration: const BoxDecoration(
                color: Color(0xFFFFF0F0),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.priority_high, color: Colors.red),
            ),
            const SizedBox(height: 10),
            const Text(
              'Cancel Booking?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              'Are you sure you want to cancel your booking #${booking.id}?',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, color: Color(0xFF66758C)),
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F9FC),
                border: Border.all(color: const Color(0xFFE1E8F0)),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                'Cancellation Policy\nA cancellation fee of ₹99 may apply if cancelled within 2 hours of the scheduled slot.',
                style: TextStyle(
                  color: Color(0xFF53657F),
                  fontSize: 10,
                  height: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context, false),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF171717),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('No, Keep Booking'),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context, true),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFE5484D),
                  side: const BorderSide(color: Color(0xFFE5484D)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('Yes, Cancel Anyway'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailLine extends StatelessWidget {
  final String label;
  final String value;

  const _DetailLine({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
