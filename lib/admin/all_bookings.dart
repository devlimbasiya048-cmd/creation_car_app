import 'package:flutter/material.dart';

import '../models/booking_model.dart';
import '../resources/app_colors.dart';
import '../services/database_service.dart';
import 'invoice_details.dart';
import 'manage_booking.dart';

/// Figma Image 1 Screen 4 & Image 2 Screen 1, 3: All Bookings with Live Firestore Stream
class AllBookingsScreen extends StatefulWidget {
  final bool isTab;

  const AllBookingsScreen({super.key, this.isTab = false});

  @override
  State<AllBookingsScreen> createState() => _AllBookingsScreenState();
}

class _AllBookingsScreenState extends State<AllBookingsScreen> {
  // 0: Pending/Confirmed, 1: In Progress, 2: Completed/Cancelled
  int _selectedFilter = 0;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  int _bucketForStatus(String status) {
    final s = status.toLowerCase();
    if (s.contains('complete') || s.contains('cancel')) {
      return 2;
    }
    if (s.contains('progress') ||
        s.contains('reached') ||
        s.contains('quality') ||
        s.contains('ready')) {
      return 1;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        automaticallyImplyLeading: !widget.isTab,
        title: const Text(
          'All Bookings',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: StreamBuilder<List<BookingModel>>(
        stream: DatabaseService.instance.getBookingsStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              !snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primaryOrange),
            );
          }

          final allBookings = snapshot.data ?? [];
          final query = _searchQuery.trim().toLowerCase();

          final pendingList = allBookings
              .where((b) => _bucketForStatus(b.status) == 0)
              .toList();
          final inProgressList = allBookings
              .where((b) => _bucketForStatus(b.status) == 1)
              .toList();
          final completedList = allBookings
              .where((b) => _bucketForStatus(b.status) == 2)
              .toList();

          final rawSelected = switch (_selectedFilter) {
            0 => pendingList,
            1 => inProgressList,
            2 => completedList,
            _ => pendingList,
          };

          final currentList = query.isEmpty
              ? rawSelected
              : rawSelected.where((b) {
                  return b.bookingId.toLowerCase().contains(query) ||
                      b.customerName.toLowerCase().contains(query) ||
                      b.serviceName.toLowerCase().contains(query) ||
                      b.vehicleName.toLowerCase().contains(query);
                }).toList();

          return Column(
            children: [
              // 1. Search Bar
              Container(
                color: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: TextField(
                          controller: _searchController,
                          onChanged: (val) => setState(() => _searchQuery = val),
                          decoration: const InputDecoration(
                            hintText: 'Search by ID, Name or Vehicle...',
                            hintStyle:
                                TextStyle(fontSize: 12, color: Colors.grey),
                            prefixIcon:
                                Icon(Icons.search, size: 20, color: Colors.grey),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child:
                          const Icon(Icons.tune, size: 20, color: Colors.black87),
                    ),
                  ],
                ),
              ),

              // 2. Filter Tabs (Pending, In Progress, Completed)
              Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    _buildFilterTab(
                      label: 'Pending (${pendingList.length})',
                      index: 0,
                    ),
                    const SizedBox(width: 8),
                    _buildFilterTab(
                      label: 'In Progress (${inProgressList.length})',
                      index: 1,
                    ),
                    const SizedBox(width: 8),
                    _buildFilterTab(
                      label: 'Completed (${completedList.length})',
                      index: 2,
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: Color(0xFFE2E8F0)),

              // 3. Bookings List
              Expanded(
                child: currentList.isEmpty
                    ? const Center(
                        child: Text(
                          'No bookings in this category.',
                          style: TextStyle(color: Colors.grey),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: currentList.length,
                        itemBuilder: (context, index) {
                          return _buildBookingCard(currentList[index]);
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFilterTab({required String label, required int index}) {
    final isSelected = _selectedFilter == index;
    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedFilter = index;
          });
        },
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryOrange : const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : const Color(0xFF64748B),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _formatSchedule(BookingModel booking) {
    final date = booking.scheduledDate.trim();
    final time = booking.scheduledTime.trim();
    if (date.isEmpty) return time;
    if (time.isEmpty || date.contains(time) || date.contains(' at ')) {
      return date;
    }
    return '$date, $time';
  }

  String _formatVehicle(BookingModel booking) {
    final name = booking.vehicleName.trim();
    final reg = booking.vehicleRegNo.trim();
    if (reg.isEmpty || name.contains(reg)) {
      return name;
    }
    return '$name ($reg)';
  }

  Widget _buildBookingCard(BookingModel booking) {
    final isPaid = booking.isPaid;
    final payType = isPaid ? 'PAID' : 'COD';
    final payColor = isPaid ? const Color(0xFF10B981) : const Color(0xFFD97706);
    final payBg = isPaid ? const Color(0xFFDCFCE7) : const Color(0xFFFEF3C7);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row 1: ID and Status Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  '#${booking.bookingId}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryOrange,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF6EA),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  booking.status,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryOrange,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),

          // Schedule Row (Full Date & Time without overflow)
          Row(
            children: [
              const Icon(Icons.schedule, size: 13, color: Colors.grey),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  _formatSchedule(booking),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Row 2: Customer Name and Price
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  booking.customerName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 8),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '₹${booking.totalAmount.toStringAsFixed(0)}',
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: payBg,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      payType,
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: payColor,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 4),

          // Row 3: Service & Vehicle
          Text(
            '${booking.serviceName} • Vehicle: ${_formatVehicle(booking)}',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
          ),
          const SizedBox(height: 14),

          // Action Row
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 38,
                  child: _selectedFilter == 2
                      ? OutlinedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => InvoiceDetailsScreen(
                                  bookingId: booking.bookingId,
                                  customerName: booking.customerName,
                                  serviceName: booking.serviceName,
                                  vehicleName: booking.vehicleName,
                                  amount: booking.totalAmount,
                                ),
                              ),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFFCBD5E1)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'VIEW INVOICE / RECEIPT',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF334155),
                            ),
                          ),
                        )
                      : ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ManageBookingScreen(
                                  bookingId: booking.bookingId,
                                  customerName: booking.customerName,
                                  serviceName: booking.serviceName,
                                  vehicleName:
                                      '${booking.vehicleName} (${booking.vehicleRegNo})',
                                  appointmentTime:
                                      '${booking.scheduledDate}, ${booking.scheduledTime}',
                                  amount: booking.totalAmount.round(),
                                  paymentMode: booking.paymentMethod,
                                  currentStatus: booking.status,
                                  isLiveTrackingMode: _selectedFilter == 1,
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: AppColors.primaryOrange,
                            elevation: 0,
                            side:
                                const BorderSide(color: AppColors.primaryOrange),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'UPDATE STATUS',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                tooltip: 'Delete Booking',
                icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('Delete Booking?'),
                      content: Text(
                        'Delete booking #${booking.bookingId} from Firestore?',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: const Text('CANCEL'),
                        ),
                        TextButton(
                          onPressed: () async {
                            final messenger = ScaffoldMessenger.of(context);
                            Navigator.pop(ctx);
                            await DatabaseService.instance
                                .deleteBooking(booking.bookingId);
                            if (!mounted) return;
                            messenger.showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Booking #${booking.bookingId} deleted',
                                ),
                              ),
                            );
                          },
                          child: const Text(
                            'DELETE',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
